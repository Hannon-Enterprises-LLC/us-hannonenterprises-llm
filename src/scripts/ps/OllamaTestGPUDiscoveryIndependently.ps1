
$ollamaDir = "$env:LOCALAPPDATA\Programs\Ollama"
$libDir = "$ollamaDir\lib\ollama"
$cudaDir = "$libDir\cuda_v12"

# Clear previous GPU overrides
Remove-Item Env:CUDA_VISIBLE_DEVICES -ErrorAction SilentlyContinue
Remove-Item Env:OLLAMA_LLM_LIBRARY -ErrorAction SilentlyContinue

# Explicitly select CUDA 12 backend
$env:GGML_BACKEND_PATH = "$cudaDir\ggml-cuda.dll"
$env:GGML_CUDA_INIT = "1"
$env:PATH = "$cudaDir;$libDir;$env:PATH"
$env:OLLAMA_LIBRARY_PATH = "$libDir;$cudaDir"

Write-Host "=== CUDA 12 Backend ===" -ForegroundColor Cyan

Write-Host "Backend: $env:GGML_BACKEND_PATH"

# Verify DLL exists
if (!(Test-Path $env:GGML_BACKEND_PATH)) {
    throw "CUDA backend DLL not found"
}

# Test GPU discovery
Write-Host "`n=== Testing GPU Discovery ===" -ForegroundColor Cyan

& "$libDir\llama-server.exe" --list-devices

Write-Host "`nExit code: $LASTEXITCODE"
