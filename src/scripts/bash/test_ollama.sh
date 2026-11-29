#!/bin/bash

# Define the URL and payload
url="http://192.168.1.149:11434/api/generate"
payload='{
  "model": "qwen3.8:27b",
  "prompt": "Explain quantum computing in simple terms"
}'

# Send the POST request and output the response
curl -X POST "$url" \
  -H "Content-Type: application/json" \
  -d "$payload"
