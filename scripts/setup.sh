
#!/bin/bash
echo "========================================="
echo " Local ChatGPT Auto Setup on Raspberry Pi"
echo " Made by Rajneesh Mahala"
echo "========================================="

set -e

sudo apt update && sudo apt upgrade -y
sudo apt install -y git curl python3 python3-pip python3-venv

echo "[+] Installing Ollama..."
curl -fsSL https://ollama.com/install.sh | sh

echo "[+] Starting Ollama and pulling model..."
ollama serve > /dev/null 2>&1 &
sleep 10
ollama pull llama3.2:1b

echo "[+] Setting up backend..."
cd ../backend
python3 -m venv venv
source venv/bin/activate
pip install fastapi uvicorn requests
deactivate

echo "[+] Setup complete"
