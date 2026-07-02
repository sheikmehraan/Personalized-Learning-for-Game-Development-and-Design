$nodeVersion = "v20.18.0"
$zipName = "node-$nodeVersion-win-x64.zip"
$url = "https://nodejs.org/dist/$nodeVersion/$zipName"
$destDir = Join-Path $PSScriptRoot ".node_env"
$zipPath = Join-Path $PSScriptRoot $zipName

Write-Host "Creating directory: $destDir"
if (-not (Test-Path $destDir)) {
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
}

Write-Host "Downloading Node.js from $url..."
Invoke-WebRequest -Uri $url -OutFile $zipPath

Write-Host "Extracting Node.js zip..."
Expand-Archive -Path $zipPath -DestinationPath $destDir -Force

Write-Host "Cleaning up zip file..."
Remove-Item -Path $zipPath -Force

# Locate node.exe inside the extracted folder
$extractedFolder = Get-ChildItem -Path $destDir -Directory | Select-Object -First 1
if ($extractedFolder) {
    # Move files from subdirectory to .node_env parent directory for cleaner pathing
    Write-Host "Moving files from $($extractedFolder.FullName) to $destDir..."
    Get-ChildItem -Path $extractedFolder.FullName | ForEach-Object {
        Move-Item -Path $_.FullName -Destination $destDir -Force
    }
    Remove-Item -Path $extractedFolder.FullName -Recurse -Force
}

Write-Host "Verifying node installation..."
& "$destDir\node.exe" --version
& "$destDir\npm.cmd" --version

Write-Host "Node.js environment setup complete!"
