# MediaPipe Backend
## Setup
1. Create Python venv
 ```bash
 python -m venv venv
 source venv/bin/activate # or venv\Scripts\activate on Windows
 pip install -r requirements.txt
 ```
2. Run:
 ```bash
 python app.py
 ```
3. Test health:
 ```bash
 curl http://localhost:5000/health
 ```
4. POST endpoint example (multipart):
 ```bash
 curl -F "file=@/path/to/image.jpg" http://localhost:5000/process_image
 ```
5. POST using base64 JSON:
 ```bash
 b64=$(base64 -w0 image.jpg)
 curl -H "Content-Type: application/json" -d '{"image_base64": "'"$b64"'"}'

http://localhost:5000/process_image
 ```
Replace the curl examples with your testing tools. For Android emulator, app
should call `http://10.0.2.2:5000/process_image`.