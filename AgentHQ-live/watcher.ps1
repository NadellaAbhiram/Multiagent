# =====================================================================
#  AGENT HQ - live bridge
#  Derives agent-status.json from real activity signals and serves the
#  dashboard over HTTP (fetch() can't read files from file://, so the
#  page must be opened via this server: http://localhost:8787/ ).
#
#  Signals, strongest first:
#    1. events.log        - agents self-report via hooks\report-status.ps1
#    2. memory-repo files - mtimes of mapped files (config.json fileMap)
#    3. git commits       - recent commits in the memory repo (auto-push)
#    4. Cowork sessions   - recently-touched session files matching agent tokens
#
#  No admin rights needed (raw TCP listener, loopback by default).
#  PowerShell 5.1 compatible. Ctrl+C to stop.
# =====================================================================
param([int]$Port = 0)

$ErrorActionPreference = 'Continue'
$Root = $PSScriptRoot
$cfg = Get-Content (Join-Path $Root 'config.json') -Raw | ConvertFrom-Json
if($Port -eq 0){ $Port = [int]$cfg.port }
$refresh   = [int]$cfg.refreshSeconds
$activeMin = [double]$cfg.activeMinutes
$staleMin  = [double]$cfg.staleMinutes
$AgentIds  = @($cfg.agents)

function Expand-Env([string]$p){ [Environment]::ExpandEnvironmentVariables($p) }

function New-Entry { @{ status='idle'; task=$null; ts=[datetime]::MinValue; src='' } }

function Set-IfNewer($table,[string]$id,[datetime]$ts,[string]$status,[string]$task,[string]$src){
  if(-not $table.ContainsKey($id)){ return }
  if($ts -gt $table[$id].ts){
    $table[$id] = @{ status=$status; task=$task; ts=$ts; src=$src }
  }
}

function Get-NewestWrite([string]$path){
  if(Test-Path $path -PathType Leaf){ return (Get-Item $path).LastWriteTime }
  if(Test-Path $path -PathType Container){
    $f = Get-ChildItem $path -Recurse -File -ErrorAction SilentlyContinue |
         Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if($f){ return $f.LastWriteTime }
  }
  return $null
}

function Compute-Status {
  $now = Get-Date
  $t = @{}
  foreach($id in $AgentIds){ $t[$id] = New-Entry }

  # -- signal 1: self-reported events.log ------------------------------
  $ev = Join-Path $Root 'events.log'
  if(Test-Path $ev){
    foreach($line in @(Get-Content $ev -Tail 800 -ErrorAction SilentlyContinue)){
      $parts = $line -split '\|', 4
      if($parts.Count -lt 3){ continue }
      $ts = New-Object datetime
      if(-not [datetime]::TryParse($parts[0], [ref]$ts)){ continue }
      $id = $parts[1].Trim(); $st = $parts[2].Trim().ToLower()
      if(@('working','idle','waiting') -notcontains $st){ continue }
      $task = ''
      if($parts.Count -ge 4){ $task = $parts[3].Trim() }
      Set-IfNewer $t $id $ts $st $task 'self-report'
    }
  }

  # -- signal 2: memory-repo file mtimes -------------------------------
  $repo = Expand-Env $cfg.memoryRepo
  if(Test-Path $repo){
    foreach($m in $cfg.fileMap){
      $p = Join-Path $repo ($m.path -replace '/', '\')
      $w = Get-NewestWrite $p
      if($w -and (($now - $w).TotalMinutes -le $activeMin)){
        Set-IfNewer $t $m.agent $w 'working' ("Updating " + $m.path) 'memory-file'
      }
    }

    # -- signal 3: recent git commits in the memory repo ---------------
    if(Get-Command git -ErrorAction SilentlyContinue){
      $since = "{0} minutes ago" -f [int]$activeMin
      $out = & git -C $repo log --all --since=$since --name-only --pretty=format:"@%ct|%s" 2>$null
      $cts = $null; $subj = ''
      foreach($line in @($out)){
        if($line -match '^@(\d+)\|(.*)$'){
          $cts  = [DateTimeOffset]::FromUnixTimeSeconds([long]$Matches[1]).LocalDateTime
          $subj = $Matches[2]
        } elseif($cts -and $line.Trim()){
          $path = $line.Trim()
          foreach($m in $cfg.fileMap){
            if($path -like ($m.path + '*')){
              Set-IfNewer $t $m.agent $cts 'working' $subj 'git'
            }
          }
        }
      }
    }
  }

  # -- signal 4: Cowork session activity (token match) -----------------
  if($cfg.scanSessions){
    $sroot = Expand-Env $cfg.sessionsRoot
    if(Test-Path $sroot){
      $cut = $now.AddMinutes(-$activeMin)
      $recent = Get-ChildItem $sroot -Recurse -File -ErrorAction SilentlyContinue |
                Where-Object { $_.LastWriteTime -gt $cut } |
                Sort-Object LastWriteTime -Descending | Select-Object -First 4000
      foreach($f in $recent){
        foreach($tok in $cfg.sessionAgentTokens.PSObject.Properties){
          if($f.FullName -match [regex]::Escape($tok.Name)){
            Set-IfNewer $t $tok.Value $f.LastWriteTime 'working' 'Active in a Cowork session' 'session'
          }
        }
      }
    }
  }

  # -- decay: stale working/waiting -> idle ----------------------------
  foreach($id in @($t.Keys)){
    $e = $t[$id]
    if(($e.status -ne 'idle') -and ($e.ts -ne [datetime]::MinValue) -and (($now - $e.ts).TotalMinutes -gt $staleMin)){
      $t[$id] = @{ status='idle'; task=$null; ts=$e.ts; src=$e.src }
    }
  }
  return $t
}

function Write-StatusFile($t){
  $agents = [ordered]@{}
  foreach($id in $AgentIds){
    $e = $t[$id]
    $o = [ordered]@{ status = $e.status }
    if($e.task){ $o.task = [string]$e.task }
    $agents[$id] = $o
  }
  $doc  = [ordered]@{ generated = (Get-Date).ToString('o'); agents = $agents }
  $json = $doc | ConvertTo-Json -Depth 5
  $tmp  = Join-Path $Root 'agent-status.json.tmp'
  [IO.File]::WriteAllText($tmp, $json, (New-Object Text.UTF8Encoding($false)))
  Move-Item $tmp (Join-Path $Root 'agent-status.json') -Force
}

# -- tiny HTTP server (raw TCP - no admin / urlacl needed) -------------
$bind = [Net.IPAddress]::Loopback
if($cfg.bindAll){ $bind = [Net.IPAddress]::Any }
$listener = New-Object Net.Sockets.TcpListener($bind, $Port)
$listener.Start()

$serverScript = {
  param($listener, $Root)
  $types = @{ '.html'='text/html; charset=utf-8'; '.json'='application/json';
              '.js'='text/javascript'; '.css'='text/css'; '.png'='image/png';
              '.md'='text/plain; charset=utf-8'; '.ico'='image/x-icon' }
  while($true){
    try{
      $client = $listener.AcceptTcpClient()
      $stream = $client.GetStream()
      $stream.ReadTimeout = 3000
      $reader = New-Object IO.StreamReader($stream)
      $req = $reader.ReadLine()
      while($true){ $h = $reader.ReadLine(); if($null -eq $h -or $h -eq ''){ break } }
      $path = '/'
      if($req -match '^GET\s+(\S+)'){ $path = $Matches[1].Split('?')[0] }
      if($path -eq '/'){ $path = '/agent-hq.html' }
      $file = Join-Path $Root ($path.TrimStart('/') -replace '/', '\')
      $ok = (Test-Path $file -PathType Leaf) -and
            ([IO.Path]::GetFullPath($file)).StartsWith([IO.Path]::GetFullPath($Root))
      if($ok){
        $bytes = [IO.File]::ReadAllBytes($file)
        $ext = [IO.Path]::GetExtension($file).ToLower()
        $ct = 'application/octet-stream'
        if($types.ContainsKey($ext)){ $ct = $types[$ext] }
        $head = "HTTP/1.1 200 OK`r`nContent-Type: $ct`r`nContent-Length: $($bytes.Length)`r`nCache-Control: no-store`r`nConnection: close`r`n`r`n"
      } else {
        $bytes = [Text.Encoding]::UTF8.GetBytes('404 not found')
        $head = "HTTP/1.1 404 Not Found`r`nContent-Type: text/plain`r`nContent-Length: $($bytes.Length)`r`nConnection: close`r`n`r`n"
      }
      $hb = [Text.Encoding]::ASCII.GetBytes($head)
      $stream.Write($hb,0,$hb.Length)
      $stream.Write($bytes,0,$bytes.Length)
      $stream.Flush()
      $client.Close()
    } catch { Start-Sleep -Milliseconds 50 }
  }
}
$ps = [powershell]::Create()
[void]$ps.AddScript($serverScript).AddArgument($listener).AddArgument($Root)
$handle = $ps.BeginInvoke()

Write-Host ""
Write-Host "  AGENT HQ live bridge running" -ForegroundColor Green
Write-Host "  dashboard : http://localhost:$Port/"
if($cfg.bindAll){
  Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue |
    Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' } |
    ForEach-Object { Write-Host ("  phone     : http://{0}:{1}/   (same Wi-Fi)" -f $_.IPAddress, $Port) }
}
Write-Host "  status    : http://localhost:$Port/agent-status.json"
Write-Host "  refresh   : every $refresh s - Ctrl+C to stop"
Write-Host ""

try{
  while($true){
    $t = Compute-Status
    Write-StatusFile $t
    $working = @($t.Values | Where-Object { $_.status -eq 'working' }).Count
    $waiting = @($t.Values | Where-Object { $_.status -eq 'waiting' }).Count
    Write-Host ("[{0:HH:mm:ss}] working={1} waiting={2} idle={3}" -f (Get-Date), $working, $waiting, ($AgentIds.Count - $working - $waiting))
    Start-Sleep -Seconds $refresh
  }
} finally {
  $listener.Stop()
  $ps.Stop(); $ps.Dispose()
}
