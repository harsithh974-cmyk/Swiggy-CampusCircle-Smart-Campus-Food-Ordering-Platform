# Runs schema.sql & seed.sql on local MySQL 8.0 and starts CampusCircle backend on port 8085
param(
    [string]$MySqlUser = "root",
    [string]$ServerPort = "8085"
)

$mysqlExe = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
if (-not (Test-Path $mysqlExe)) {
    Write-Error "mysql.exe not found at $mysqlExe"
    exit 1
}

$secPass = Read-Host -AsSecureString "Enter MySQL password for user '$MySqlUser'"
$bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secPass)
$plainPass = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)

$env:MYSQL_PWD = $plainPass
Write-Host "Creating campus_circle schema & seed data in MySQL 8.0..."
Get-Content "$PSScriptRoot\..\database\schema.sql" | & $mysqlExe -u $MySqlUser
Get-Content "$PSScriptRoot\..\database\seed.sql" | & $mysqlExe -u $MySqlUser

$env:SPRING_PROFILES_ACTIVE = "mysql"
$env:DB_USERNAME = $MySqlUser
$env:DB_PASSWORD = $plainPass

Write-Host "Starting CampusCircle backend connected to MySQL 8.0 on port $ServerPort..."
java -jar "$PSScriptRoot\..\backend\target\campuscircle-backend-1.0.0.jar" --server.port=$ServerPort
