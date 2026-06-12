# Agents (or you) call this to self-report status - the strongest live signal.
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File report-status.ps1 -Agent seo-writer -Status working -Task "Drafting blog post"
#   powershell -NoProfile -ExecutionPolicy Bypass -File report-status.ps1 -Agent seo-writer -Status idle
param(
  [Parameter(Mandatory=$true)][string]$Agent,
  [ValidateSet('working','idle','waiting')][string]$Status = 'working',
  [string]$Task = ''
)
$line = (Get-Date).ToString('o') + '|' + $Agent + '|' + $Status + '|' + ($Task -replace "[\r\n]", ' ')
Add-Content -Path (Join-Path (Split-Path $PSScriptRoot) 'events.log') -Value $line -Encoding UTF8
