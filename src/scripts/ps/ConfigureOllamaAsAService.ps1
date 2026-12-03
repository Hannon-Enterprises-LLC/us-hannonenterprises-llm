$nssm = "C:\tools\nssm-2.24\nssm-2.24\win64\nssm.exe"
$ollama = "C:\Users\Administrator\AppData\Local\Programs\Ollama\ollama.exe"

New-Item -ItemType Directory -Path "C:\Ollama\Models" -Force
New-Item -ItemType Directory -Path "C:\Ollama\Logs" -Force

# Install Windows service
& $nssm install Ollama $ollama serve

# Configure service
& $nssm set Ollama DisplayName "Ollama AI Server"
& $nssm set Ollama Description "Local LLM Inference Server"
& $nssm set Ollama AppDirectory "C:\Users\Administrator\AppData\Local\Programs\Ollama\"
& $nssm set Ollama Start SERVICE_AUTO_START

# Automatically restart if Ollama crashes
& $nssm set Ollama AppExit Default Restart
& $nssm set Ollama AppRestartDelay 5000

# Configure logging
& $nssm set Ollama AppStdout "C:\Ollama\Logs\stdout.log"
& $nssm set Ollama AppStderr "C:\Ollama\Logs\stderr.log"
& $nssm set Ollama AppRotateFiles 1
& $nssm set Ollama AppRotateOnline 1
& $nssm set Ollama AppRotateBytes 10485760