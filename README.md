# Luminous English Class

## Run the project
1. Install Flutter and Android Studio/VS Code.
2. Extract this project.
3. Open a terminal in this folder.
4. Run:
   flutter pub get
   flutter analyze
   flutter run

## Logo
The login screen uses an icon rather than `assets/images/logo.png`, so the project runs
without needing an image asset. You can add your own logo later.

## Media URLs
The audio URLs in `data/learning_data.dart` and video URLs in
`screens/video_player_screen.dart` are demonstration URLs. Replace them with
your own educational audio/video files before publishing. Audio playback requires
internet access. Video playback requires internet access and a supported video URL.

## Android internet permission
Check `android/app/src/main/AndroidManifest.xml` and ensure this line is inside
the `<manifest>` element, before `<application>`:
`<uses-permission android:name="android.permission.INTERNET" />`

## Project organization
Each screen has a separate Dart file. Reusable learning and quiz data are kept
outside the screen widgets.
