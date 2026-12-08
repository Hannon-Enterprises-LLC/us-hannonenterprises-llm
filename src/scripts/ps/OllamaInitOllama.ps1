<#
ollama list
ollama run qwen3.8:27b
ollama serve qwen3.8:27b
ollama run qwen3.8:27b
irm https://ollama.com/install.ps1 | iex
ollama pull qwen2.5-coder:7b
ollama run qwen2.5-coder:7b
#>

<#
[Environment]::SetEnvironmentVariable("OLLAMA_CONTEXT_LENGTH", "8192", "Machine")
[Environment]::SetEnvironmentVariable("OLLAMA_NUM_PARALLEL", "1", "Machine")
[Environment]::SetEnvironmentVariable("OLLAMA_MAX_LOADED_MODELS", "1", "Machine")
[Environment]::SetEnvironmentVariable("OLLAMA_KEEP_ALIVE", "-1", "Machine")
#>
<#
$env:OLLAMA_HOST = "0.0.0.0:11434"
$env:OLLAMA_CONTEXT_LENGTH = "4096"
$env:OLLAMA_NUM_PARALLEL = "1"
$env:OLLAMA_MAX_LOADED_MODELS = "1"
$env:OLLAMA_KEEP_ALIVE = "-1"
#>

#**Configure Ollama's context window**
<#
[Environment]::SetEnvironmentVariable(
    "OLLAMA_CONTEXT_LENGTH",
    "32768",
    "Machine"
)

#Verify the setting:
[Environment]::GetEnvironmentVariable(
    "OLLAMA_CONTEXT_LENGTH",
    "Machine"
)
#>


$env:OLLAMA_HOST = "0.0.0.0:11434"
$env:OLLAMA_CONTEXT_LENGTH = "65536"
$env:OLLAMA_NUM_PARALLEL = "1"
$env:OLLAMA_MAX_LOADED_MODELS = "1"
$env:OLLAMA_FLASH_ATTENTION = "1"
$env:OLLAMA_KV_CACHE_TYPE = "q8_0"
$env:OLLAMA_KEEP_ALIVE = "-1"
$env:OLLAMA_DEBUG = "1"
#ollama serve