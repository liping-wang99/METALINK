Write-Host "========================================"
Write-Host "  METALINK APP 开发工具下载脚本"
Write-Host "========================================"
Write-Host ""

$downloadDir = "$env:USERPROFILE\Downloads\MetalinkDevTools"
New-Item -ItemType Directory -Path $downloadDir -Force

Write-Host "[1/4] 下载 Docker Desktop..."
$dockerUrl = "https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe"
$dockerPath = "$downloadDir\DockerDesktopInstaller.exe"
Invoke-WebRequest -Uri $dockerUrl -OutFile $dockerPath
Write-Host "  OK: Docker Desktop 已下载到: $dockerPath"

Write-Host "[2/4] 下载 kubectl..."
$kubectlUrl = "https://dl.k8s.io/release/v1.31.0/bin/windows/amd64/kubectl.exe"
$kubectlPath = "$downloadDir\kubectl.exe"
Invoke-WebRequest -Uri $kubectlUrl -OutFile $kubectlPath
Write-Host "  OK: kubectl 已下载到: $kubectlPath"

Write-Host "[3/4] 下载 Helm..."
$helmUrl = "https://get.helm.sh/helm-v3.16.3-windows-amd64.zip"
$helmPath = "$downloadDir\helm.zip"
Invoke-WebRequest -Uri $helmUrl -OutFile $helmPath
Write-Host "  OK: Helm 已下载到: $helmPath"

Write-Host "[4/4] 下载 JDK 21..."
$jdkUrl = "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.5%2B11/OpenJDK21U-jdk_x64_windows_hotspot_21.0.5_11.zip"
$jdkPath = "$downloadDir\openjdk21.zip"
Invoke-WebRequest -Uri $jdkUrl -OutFile $jdkPath
Write-Host "  OK: JDK 21 已下载到: $jdkPath"

Write-Host ""
Write-Host "========================================"
Write-Host "  所有工具已下载完成!"
Write-Host "  下载目录: $downloadDir"
Write-Host "========================================"
Write-Host ""
Write-Host "下一步安装步骤:"
Write-Host "1. 双击 DockerDesktopInstaller.exe 安装 Docker Desktop"
Write-Host "2. 将 kubectl.exe 移动到 C:\Users\Administrator\tools\kubectl"
Write-Host "3. 解压 helm.zip 到 C:\Users\Administrator\tools\helm"
Write-Host "4. 解压 openjdk21.zip 到 C:\Program Files\Eclipse Adoptium"
Write-Host "========================================"
