$ErrorActionPreference = "Stop"

$RootDir = Split-Path -Parent $PSScriptRoot
$FrontendDir = Join-Path $RootDir "frontend"
$BackendDir = Join-Path $RootDir "backend"
$StaticDir = Join-Path $BackendDir "src\main\resources\static"

Write-Host "==> 1. Building React + Vite frontend..."
Set-Location $FrontendDir
npm.cmd run build
if ($LASTEXITCODE -ne 0) { throw "Frontend build failed" }

Write-Host "==> 2. Bundling frontend/dist into Spring Boot static resources..."
if (Test-Path $StaticDir) {
    Remove-Item -Recurse -Force $StaticDir
}
New-Item -ItemType Directory -Path $StaticDir | Out-Null
Copy-Item -Recurse -Force (Join-Path $FrontendDir "dist\*") $StaticDir

Write-Host "==> 3. Running tests & packaging unified Spring Boot JAR..."
Set-Location $BackendDir
$MvnCmd = "mvn.cmd"
$IdeaMvn = "C:\Program Files\JetBrains\IntelliJ IDEA 2025.3.1.1\plugins\maven\lib\maven3\bin\mvn.cmd"
if (-not (Get-Command $MvnCmd -ErrorAction SilentlyContinue) -and (Test-Path $IdeaMvn)) {
    $MvnCmd = $IdeaMvn
}
& $MvnCmd -o clean package
if ($LASTEXITCODE -ne 0) { throw "Backend build failed" }

$JarPath = Join-Path $BackendDir "target\campuscircle-backend-2.0.0.jar"
Write-Host ""
Write-Host "BUILD COMPLETE: $JarPath"
Write-Host "Run production app locally with:"
Write-Host "  cd `"$BackendDir`"; java -jar target\campuscircle-backend-2.0.0.jar --server.port=8085"
