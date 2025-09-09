@echo off
echo ========================================
echo FitCoach Firebase Setup Script
echo ========================================
echo.

echo Installing Firebase CLI globally...
npm install -g firebase-tools

echo.
echo Please follow these steps:
echo 1. Go to https://console.firebase.google.com/
echo 2. Create a new project
echo 3. Enable Hosting and Firestore Database
echo 4. Get your Firebase configuration
echo 5. Update the config in index.html
echo 6. Update .firebaserc with your project ID
echo.

echo Installing project dependencies...
npm install

echo.
echo Next steps:
echo 1. Run: firebase login
echo 2. Run: firebase init
echo 3. Run: firebase deploy
echo.

echo Setup complete! Check FIREBASE_SETUP.md for detailed instructions.
pause
