# Download the zip directly to temp directory
$zipFile = Join-Path $env:TEMP "Win-Debloater.zip"
Invoke-WebRequest -Uri "https://codeberg.org/shm0rt/Win-Debloater/archive/main.zip" -OutFile $zipFile

# Extract the zip
Expand-Archive -Path $zipFile -DestinationPath $env:TEMP -Force

# Change to the extracted directory
$extractedDir = Join-Path $env:TEMP "Win-Debloater-main"
Set-Location -Path $extractedDir

# Run the script
& ".\Debloat.ps1"

# Keep window open until user presses Enter
Write-Host "Debloating complete! Press Enter to exit..." -ForegroundColor Green
Read-Host

# Clean up
Set-Location -Path $env:TEMP
Remove-Item -Path $extractedDir -Recurse -Force
Remove-Item -Path $zipFile -Force
