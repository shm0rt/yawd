# Download the zip directly to temp directory
$zipFile = Join-Path $env:TEMP "Win-Debloater.zip"
Invoke-WebRequest -Uri "https://codeberg.org/shm0rt/Win-Debloater/archive/main.zip" -OutFile $zipFile

# Extract the zip
Expand-Archive -Path $zipFile -DestinationPath $env:TEMP -Force

# Find the directory containing Debloat.ps1
$debloatScript = Get-ChildItem -Path $env:TEMP -Recurse -Filter "Debloat.ps1" | Select-Object -First 1
$extractedDir = $debloatScript.DirectoryName

# Change to the extracted directory
Set-Location -Path $extractedDir

# Run the script
& ".\Debloat.ps1"

# Keep window open until user presses Enter
Write-Host "Debloating complete! Press Enter to exit..." -ForegroundColor Green
Read-Host

# Clean up
Set-Location -Path $env:TEMP
Remove-Item -Path $zipFile -Force
Remove-Item -Path $extractedDir -Recurse -Force
