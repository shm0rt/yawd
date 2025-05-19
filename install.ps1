$tempDir = Join-Path $env:TEMP "Win-Debloater"
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
$zipFile = Join-Path $tempDir "main.zip"
Invoke-WebRequest -Uri "https://codeberg.org/shm0rt/Win-Debloater/archive/main.zip" -OutFile $zipFile
Expand-Archive -Path $zipFile -DestinationPath $tempDir -Force
$extractedDir = Join-Path $tempDir "Win-Debloater-main"
Set-Location -Path $extractedDir
& ".\Debloat.ps1"
Write-Host "Debloating complete! Press Enter to exit..." -ForegroundColor Green
Read-Host
Set-Location -Path $env:TEMP # Change directory before removing
Remove-Item -Path $tempDir -Recurse -Force
