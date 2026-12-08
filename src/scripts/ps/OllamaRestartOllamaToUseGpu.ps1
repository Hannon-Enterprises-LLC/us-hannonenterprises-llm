# Stop Ollama
Get-Process -Name "ollama*" -ErrorAction SilentlyContinue |
    Stop-Process -Force

# Remove CPU overrides
Remove-Item Env:OLLAMA_LLM_LIBRARY -ErrorAction SilentlyContinue

# Select the NVIDIA GPU
$env:CUDA_VISIBLE_DEVICES = "0"

# Enable debugging
$env:OLLAMA_DEBUG = "1"

# Reduce context memory requirements
$env:OLLAMA_CONTEXT_LENGTH = "8192"

# Start Ollama
#ollama serve