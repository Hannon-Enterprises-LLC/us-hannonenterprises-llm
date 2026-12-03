$body = @{
    model = "qwen3-coder:30b"
    keep_alive = -1
    stream = $false
    options = @{
        num_ctx = 8192
        num_gpu = 999
    }
} | ConvertTo-Json -Depth 5

Invoke-RestMethod `
    -Uri "http://localhost:11434/api/generate" `
    -Method Post `
    -ContentType "application/json" `
    -Body $body