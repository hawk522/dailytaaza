# Daily Taaza (Flutter Android App)

Native Flutter rebuild of the **Daily Taaza** grocery storefront (`Home`, `Shop`, `Categories`, `Product Detail`, `1 Rs Room`, `Basket`, `Checkout`, `Orders`, `Profile`, and `Login / Signup`), including fixes for broken thumbnails, Home hero search navigation, strict 1-unit `1 Rs Room` enforcement, delivery address validation, and dynamic Home delivery location display.

## How to get your `.apk` via GitHub Actions (No Android SDK needed locally)

1. Create a new GitHub repository and push this folder:
   ```bash
   git init
   git add .
   git commit -m "Initial Daily Taaza Flutter app"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<your-repo>.git
   git push -u origin main
   ```
2. Open your repository on GitHub and click the **Actions** tab.
3. Open the **Build Daily Taaza Android APK** workflow run (or click **Run workflow**).
4. Once it finishes, download the **`daily-taaza-apk`** artifact zip at the bottom of the run page — inside is **`app-release.apk`** ready to install on Android.

## How to build locally (if Android Studio / Android SDK is installed later)

```bash
flutter pub get
flutter test
flutter build apk --release
```
The compiled file will be at `build/app/outputs/flutter-apk/app-release.apk`.
