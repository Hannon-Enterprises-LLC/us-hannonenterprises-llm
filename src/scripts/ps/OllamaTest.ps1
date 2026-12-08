# Define the URL and payload
$url = "http://192.168.1.149:11434/api/generate"
$body = @{
    # model = "qwen3.8:27b"
    model = "qwen2.5-coder:7b"
    prompt = "Explain quantum computing in simple terms"
} | ConvertTo-Json -Depth 10

# Send the POST request
$response = Invoke-RestMethod -Uri $url -Method Post -Body $body -ContentType "application/json"

#Invoke-RestMethod -Uri "http://192.168.1.149:11434/api/tags"

# Output the response
$response

Get-ChildItem Env: | Where-Object {
    $_.Name -match "OLLAMA|CUDA|NVIDIA"
}

#C:\Users\Administrator\AppData\Local\Programs\Ollama