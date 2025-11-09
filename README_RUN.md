# Social AI — Ready Project

This is a ready-to-run Flutter project skeleton (Flutter 3.35). It includes:
- Modular folder layout
- Riverpod providers
- Mock AI / Firebase / Share services (console logs)
- UI flow: Splash → Onboarding → Home → Suggestions → Gallery → Preview → Profile → Premium

## Run (iOS on macOS)
```
flutter pub get
open -a Simulator
flutter run -d "iPhone 15 Pro"
```
If pods are needed:
```
cd ios && pod install && cd ..
flutter run -d "iPhone 15 Pro"
```

## Run (Android)
```
flutter pub get
flutter devices
flutter run -d <android_device_id>
```

## Notes
- All mock logs print to your terminal.
- Replace mock logic with real APIs where marked with TODOs.
