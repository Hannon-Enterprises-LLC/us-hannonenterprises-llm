
Write-Host "`n=== Ollama GPU Diagnostics ===" -ForegroundColor Cyan

$ollamaExe = (Get-Command ollama.exe -ErrorAction Stop).Source
$ollamaDir = Split-Path $ollamaExe
$libDir = Join-Path $ollamaDir "lib\ollama"

Write-Host "`nOllama executable: $ollamaExe"
Write-Host "Ollama directory:  $ollamaDir"
Write-Host "Library directory: $libDir"

# Check NVIDIA GPU
Write-Host "`n=== NVIDIA GPU ===" -ForegroundColor Cyan
nvidia-smi -L

# Check Windows device status
Write-Host "`n=== Windows Display Devices ===" -ForegroundColor Cyan
Get-PnpDevice -Class Display |
    Format-Table Status, FriendlyName -AutoSize

# Check CUDA libraries
Write-Host "`n=== CUDA Libraries ===" -ForegroundColor Cyan

if (Test-Path $libDir) {
    $files = Get-ChildItem $libDir -Recurse -File |
        Where-Object {
            $_.Name -match "cuda|cublas|cudart"
        }

    if ($files) {
        $files | Select-Object FullName,
            @{Name="SizeMB";Expression={
                [math]::Round($_.Length / 1MB, 2)
            }} | Format-Table -AutoSize
    }
    else {
        Write-Host "No CUDA libraries found!" -ForegroundColor Red
    }
}
else {
    Write-Host "Library directory missing!" -ForegroundColor Red
}

# Check CUDA 12 backend
$cuda12 = Join-Path $libDir "cuda_v12"

if (Test-Path $cuda12) {
    Write-Host "CUDA 12 backend FOUND" -ForegroundColor Green
}
else {
    Write-Host "CUDA 12 backend NOT FOUND" -ForegroundColor Red
}

# Check CUDA 13 backend
$cuda13 = Join-Path $libDir "cuda_v13"

if (Test-Path $cuda13) {
    Write-Host "CUDA 13 backend FOUND" -ForegroundColor Green
}
else {
    Write-Host "CUDA 13 backend NOT FOUND" -ForegroundColor Yellow
}

# Check environment variables
Write-Host "`n=== Environment Variables ===" -ForegroundColor Cyan

Get-ChildItem Env: | Where-Object {
    $_.Name -match "OLLAMA|CUDA|NVIDIA|GGML"
} | Format-Table -AutoSize

# Check loaded models
Write-Host "`n=== Ollama Models ===" -ForegroundColor Cyan
ollama ps

Write-Host "`n=== Diagnostics Complete ===" -ForegroundColor Cyan
