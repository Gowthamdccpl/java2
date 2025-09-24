#!/usr/bin/env pwsh
Write-Host "Simple Java Project build script (PowerShell)"

function Check-Command($cmd) {
    $proc = Get-Command $cmd -ErrorAction SilentlyContinue
    return $null -ne $proc
}

if (-not (Check-Command javac) -or -not (Check-Command java)) {
    Write-Host "ERROR: 'javac' and/or 'java' not found in PATH."
    Write-Host "Install a JDK (e.g., Temurin/Adoptium or Oracle) and ensure its 'bin' directory is in PATH."
    Write-Host "Temporary (current session) example:"
    Write-Host "  $env:JAVA_HOME = 'C:\\path\\to\\jdk' ; $env:Path = $env:JAVA_HOME + '\\bin;' + $env:Path"
    exit 1
}

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $projectRoot

if (Test-Path out) { Remove-Item -Recurse -Force out }
New-Item -ItemType Directory -Path out | Out-Null

$javaFiles = Get-ChildItem -Path src\main\java -Recurse -Filter *.java | ForEach-Object { $_.FullName }
if ($javaFiles.Count -eq 0) {
    Write-Host "No Java source files found under src/main/java"
    Pop-Location
    exit 1
}

Write-Host "Compiling Java sources..."
& javac -d out $javaFiles
if ($LASTEXITCODE -ne 0) {
    Write-Host "Compilation failed."
    Pop-Location
    exit $LASTEXITCODE
}

Write-Host "Running application..."
& java -cp out com.example.App

Pop-Location
