Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  METALINK APP Development Environment" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$toolsDir = "$env:USERPROFILE\tools"
$downloadDir = "$env:USERPROFILE\Downloads\MetalinkDevTools"

Write-Host "[Step 1/5] Creating directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path "$toolsDir\kubectl" -Force -ErrorAction SilentlyContinue | Out-Null
New-Item -ItemType Directory -Path "$toolsDir\helm" -Force -ErrorAction SilentlyContinue | Out-Null
Write-Host "  [OK] Directories created" -ForegroundColor Green
Write-Host ""

Write-Host "[Step 2/5] Copying kubectl..." -ForegroundColor Yellow
if (Test-Path "$downloadDir\kubectl.exe") {
    Copy-Item -Path "$downloadDir\kubectl.exe" -Destination "$toolsDir\kubectl\kubectl.exe" -Force -ErrorAction SilentlyContinue
    Write-Host "  [OK] kubectl copied" -ForegroundColor Green
}
Write-Host ""

Write-Host "[Step 3/5] Configuring Helm..." -ForegroundColor Yellow
if (Test-Path "$downloadDir\helm.zip") {
    Copy-Item -Path "$downloadDir\helm.zip" -Destination "$toolsDir\helm\helm.zip" -Force -ErrorAction SilentlyContinue
    Expand-Archive -Path "$toolsDir\helm\helm.zip" -DestinationPath "$toolsDir\helm" -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "$toolsDir\helm\helm.zip" -Force -ErrorAction SilentlyContinue
    Write-Host "  [OK] Helm configured" -ForegroundColor Green
}
Write-Host ""

Write-Host "[Step 4/5] Configuring JDK 21..." -ForegroundColor Yellow
if (Test-Path "$downloadDir\openjdk21.zip") {
    Copy-Item -Path "$downloadDir\openjdk21.zip" -Destination "$toolsDir\openjdk21.zip" -Force -ErrorAction SilentlyContinue
    Expand-Archive -Path "$toolsDir\openjdk21.zip" -DestinationPath "$toolsDir" -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "$toolsDir\openjdk21.zip" -Force -ErrorAction SilentlyContinue
    Write-Host "  [OK] JDK 21 configured" -ForegroundColor Green
}
Write-Host ""

Write-Host "[Step 5/5] Configuring environment variables..." -ForegroundColor Yellow
$jdkPath = Get-ChildItem -Path $toolsDir -Filter "jdk-*" -ErrorAction SilentlyContinue | Select-Object -First 1
if ($jdkPath) {
    $javaHome = $jdkPath.FullName
    $env1 = "$toolsDir\kubectl"
    $env2 = "$toolsDir\helm\windows-amd64"
    $env3 = "$javaHome\bin"
    
    $pathAdded = $false
    
    $oldPath = [Environment]::GetEnvironmentVariable('PATH', 'User')
    $newPath = $oldPath
    
    if ($oldPath -notlike "*$env1*") { $newPath = $newPath + ';' + $env1; $pathAdded = $true }
    if ($oldPath -notlike "*$env2*") { $newPath = $newPath + ';' + $env2; $pathAdded = $true }
    if ($oldPath -notlike "*$env3*") { $newPath = $newPath + ';' + $env3; $pathAdded = $true }
    
    if ($pathAdded) {
        try {
            [Environment]::SetEnvironmentVariable('PATH', $newPath, 'User')
            Write-Host "  [OK] Environment variables configured (User level)" -ForegroundColor Green
        } catch {
            Write-Host "  [WARNING] Could not modify system PATH, adding to current session only" -ForegroundColor Yellow
            $env:PATH = $env:PATH + ";$env1;$env2;$env3"
            Write-Host "  [OK] Environment variables configured (Current session)" -ForegroundColor Green
        }
    } else {
        Write-Host "  [OK] Environment variables already configured" -ForegroundColor Green
    }
}
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Installation Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "  1. Install Docker Desktop manually" -ForegroundColor Gray
Write-Host "  2. Double-click: $downloadDir\DockerDesktopInstaller.exe" -ForegroundColor Gray
Write-Host "  3. Restart your computer" -ForegroundColor Gray
Write-Host ""
Write-Host "Verification commands:" -ForegroundColor Yellow
Write-Host "  kubectl version --client" -ForegroundColor Gray
Write-Host "  helm version" -ForegroundColor Gray
Write-Host "  java -version" -ForegroundColor Gray
Write-Host "  docker --version" -ForegroundColor Gray
Write-Host ""
