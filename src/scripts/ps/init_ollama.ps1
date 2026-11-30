<#
ollama list
ollama run qwen3.8:27b
ollama serve qwen3.8:27b
ollama run qwen3.8:27b
irm https://ollama.com/install.ps1 | iex
Get-Process ollama* -ErrorAction SilentlyContinue | Stop-Process -Force

256K
$env:OLLAMA_CONTEXT_LENGTH = "262144"
$env:OLLAMA_HOST = "0.0.0.0:11434"
Variable name: OLLAMA_KEEP_ALIVE
Variable value: -1
#>


$env:OLLAMA_HOST = "0.0.0.0:11434"
$env:OLLAMA_CONTEXT_LENGTH = "4096"
$env:OLLAMA_NUM_PARALLEL = "1"
$env:OLLAMA_MAX_LOADED_MODELS = "1"
$env:OLLAMA_KEEP_ALIVE = "-1"

ollama serve qwen3.8:27b
ollama run qwen3.8:27b