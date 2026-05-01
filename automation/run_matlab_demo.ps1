$matlab = "E:\MATLABR2024b\bin\matlab.exe"
$projectRoot = "C:\Users\TR\Desktop\codex\matlab"

if (-not (Test-Path $matlab)) {
    Write-Error "MATLAB executable not found at $matlab"
    exit 1
}

Push-Location $projectRoot
try {
    & $matlab -batch "main_er7_900_demo"
} finally {
    Pop-Location
}
