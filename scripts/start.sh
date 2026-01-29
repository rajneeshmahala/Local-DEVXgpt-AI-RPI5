
#!/bin/bash
echo "Starting Local ChatGPT by Rajneesh Mahala"

ollama serve > /dev/null 2>&1 &

cd ../backend
source venv/bin/activate
uvicorn main:app --host 0.0.0.0 --port 8000 &

cd ../frontend
python3 -m http.server 9000 &

echo "Frontend: http://localhost:9000"
echo "Backend: http://localhost:8000"