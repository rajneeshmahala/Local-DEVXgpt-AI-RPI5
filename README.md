
# Local ChatGPT on Raspberry Pi 5
Made by **Rajneesh Mahala**

This project creates your own ChatGPT-style AI system using:
- Raspberry Pi 5
- Local LLM (Ollama)
- FastAPI backend
- Simple frontend UI
- Shell scripts for automation

## Folder Structure
rpi-chatgpt/
├── backend/
├── frontend/
├── scripts/
│   ├── setup.sh
│   └── start.sh
└── README.md

## Installation

```bash
cd scripts
chmod +x setup.sh start.sh
./setup.sh
```

## Start System

```bash
./start.sh
```

Update `<RPI-IP>` in:
- frontend/index.html
- scripts/start.sh

Example:
```
http://192.168.1.50:9000 (localhost on prem)
```

## Architecture
User → Frontend → FastAPI → Local LLM → Response

This is a complete DevOps + AI project running locally on Raspberry Pi.

---
Made with ❤️ by Rajneesh Mahala
