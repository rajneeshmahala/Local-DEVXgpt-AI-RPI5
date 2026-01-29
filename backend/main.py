
from fastapi import FastAPI
from pydantic import BaseModel
import requests

app = FastAPI(title="Local ChatGPT - Made by Rajneesh Mahala")

OLLAMA_URL = "http://localhost:11434/api/generate"
MODEL = "llama3.2:1b"

class ChatRequest(BaseModel):
    message: str

@app.post("/chat")
def chat(req: ChatRequest):
    payload = {
        "model": MODEL,
        "prompt": req.message,
        "stream": False
    }
    response = requests.post(OLLAMA_URL, json=payload)
    return {"reply": response.json()["response"]}
