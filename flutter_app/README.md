# Flutter App
## Setup
1. Place Firebase config files:
 - Android: `android/app/google-services.json`
2. Update `lib/services/api_service.dart` backend
URL if you're running backend on device.
3. Run:
 ```bash
 flutter pub get
 flutter run
 ```
4. On Android emulator, use `10.0.2.2:5000` (already set in code). On a physical
device, use your host machine IP (e.g., `http://192.168.0.10:5000`).
## Notes
- Ensure the app has camera and storage permissions.
- Firestore rules for development: set open rules for quick testing, but secure
for production.
