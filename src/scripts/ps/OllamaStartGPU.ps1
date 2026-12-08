
# Stop Ollama services
Get-Service -Name "*ollama*" -ErrorAction SilentlyContinue |
    Stop-Service -Force

# Stop Ollama processes
Get-Process -Name "ollama*" -ErrorAction SilentlyContinue |
    Stop-Process -Force

Start-Sleep -Seconds 3




# Remove GPU selection overrides
$variables = @(
    "CUDA_VISIBLE_DEVICES",
    "OLLAMA_LLM_LIBRARY",
    "GGML_CUDA_INIT",
    "GGML_VK_VISIBLE_DEVICES",
    "CUDA_ERROR_LEVEL",
    "OLLAMA_LIBRARY_PATH"
)

foreach ($variable in $variables) {
    Remove-Item "Env:$variable" -ErrorAction SilentlyContinue
}

# Configure Ollama
$env:OLLAMA_DEBUG = "2"
#$env:OLLAMA_CONTEXT_LENGTH = "8192"
$env:OLLAMA_CONTEXT_LENGTH = $null
$env:OLLAMA_CONTEXT_LENGTH = "65536"
$env:OLLAMA_NUM_PARALLEL = "1"
$env:OLLAMA_MAX_LOADED_MODELS = "1"
$env:OLLAMA_KEEP_ALIVE = "-1"
$env:OLLAMA_VULKAN = "0"

# Verify the setting is applied
Write-Host "Context length set to: $($env:OLLAMA_CONTEXT_LENGTH) tokens"

Write-Host "Starting Ollama with automatic GPU discovery" `
    -ForegroundColor Green

# Start Ollama
cmd.exe /c "ollama serve 2>&1" |
    Tee-Object -FilePath "$env:TEMP\ollama-gpu-debug.log"
