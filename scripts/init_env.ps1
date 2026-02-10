$ErrorActionPreference = "Stop"

# Set Vitis HLS path for the current PowerShell session.
$env:VITIS_HLS_HOME = "D:\Xilinx\Vitis_HLS\2023.2"
$binPath = Join-Path $env:VITIS_HLS_HOME "bin"

if (-not ($env:PATH -split ";" | Where-Object { $_ -eq $binPath })) {
    $env:PATH = $binPath + ";" + $env:PATH
}

Write-Host "Vitis HLS initialized: $env:VITIS_HLS_HOME"
Write-Host "PATH includes: $binPath"
