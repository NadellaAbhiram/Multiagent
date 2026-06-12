@echo off
rem Creates a Startup-folder shortcut so the watcher runs at sign-in (no admin needed).
set SC=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\AgentHQ.lnk
powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SC%'); $s.TargetPath = 'powershell.exe'; $s.Arguments = '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"%~dp0watcher.ps1\"'; $s.WorkingDirectory = '%~dp0'; $s.Save()"
echo Installed: %SC%
echo The watcher will start hidden at every sign-in. Open http://localhost:8787/ to view.
pause
