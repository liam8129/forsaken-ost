@echo off
setlocal
set "__OST_FILE=%~1"
if "%__OST_FILE%"=="" set "__OST_FILE=%~dp0..\Forsaken OST (Roblox).txt"
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$OutputEncoding = [Console]::OutputEncoding = [Text.UTF8Encoding]::new($false);" ^
  "$p = $env:__OST_FILE;" ^
  "$rx = '^https?://(?:www\.|m\.|music\.)?(?:youtube\.com/(?:watch\?\S*v=|shorts/|live/)|youtu\.be/)\S+$';" ^
  "$lines = [IO.File]::ReadAllLines($p);" ^
  "$n = 0;" ^
  "for ($i = 0; $i -lt $lines.Count; $i++) {" ^
  "  $u = $lines[$i].Trim();" ^
  "  if ($u -match $rx) {" ^
  "    $r = @(yt-dlp --no-playlist --no-warnings -q --encoding utf-8 --print id --print title -- $u);" ^
  "    if ($LASTEXITCODE -eq 0 -and $r.Count -ge 2 -and $r[0] -and $r[1]) {" ^
  "      $lines[$i] = 'https://youtu.be/' + $r[0] + ' | ' + $r[1];" ^
  "      Write-Host $lines[$i]; $n++" ^
  "    } else { Write-Warning ('Skipped: ' + $u) }" ^
  "  }" ^
  "};" ^
  "if ($n -gt 0) { [IO.File]::WriteAllText($p, ($lines -join [Environment]::NewLine) + [Environment]::NewLine, [Text.UTF8Encoding]::new($false)) };" ^
  "Write-Host ('Formatted ' + $n + ' link(s).')"
