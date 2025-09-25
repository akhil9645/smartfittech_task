[# MediaPipe Pose Sync App
Complete project: Flutter client + Flask backend running MediaPipe Pose.
## What is included
- Backend (Flask + MediaPipe) at `/backend`.
- Flutter app at `/flutter_app`.
## Quickstart
1. Start backend:
 - cd backend
 - python -m venv venv
 - source venv/bin/activate
 - pip install -r requirements.txt
 - python app.py
2. Configure Firebase and place config files in `/flutter_app/android` and `/
flutter_app/ios`.
3. Run Flutter app:
 - cd flutter_app
 - flutter pub get
 - flutter run
## Architecture overview
- Flutter app stores entries locally in SQLite and immediately attempts to sync
to Firebase (Storage + Firestore).
- Backend uses MediaPipe to compute 33 pose landmarks and returns JSON.
- Errors are logged both locally (SQLite logs) and pushed to Firestore logs
collection (best-effort).
## Deliverables
- Full source code set above.
- This README and per-subfolder READMEs.
## Important notes for the tech team
- This repository assumes you will run the backend and app on developer
machines.
](https://github.com/akhil9645/smartfittech_task.git)
