# Firebase Setup Guide for FitCoach Website

This guide will help you deploy your FitCoach website to Firebase Hosting and set up Firestore for contact form submissions.

## Prerequisites

- Node.js installed on your computer (version 14 or higher)
- A Google account
- Git (optional but recommended)

## Step 1: Install Firebase CLI

Open your terminal/command prompt and run:

```bash
npm install -g firebase-tools
```

## Step 2: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter a project name (e.g., "fitcoach-website")
4. Choose whether to enable Google Analytics (recommended)
5. Click "Create project"

## Step 3: Enable Firebase Services

### Enable Hosting
1. In your Firebase project console, click "Hosting" in the left sidebar
2. Click "Get started"
3. Click "Continue to console"

### Enable Firestore Database
1. In your Firebase project console, click "Firestore Database" in the left sidebar
2. Click "Create database"
3. Choose "Start in test mode" (for development)
4. Select a location closest to your users
5. Click "Done"

### Enable Authentication
1. In your Firebase project console, click "Authentication" in the left sidebar
2. Click "Get started"
3. Go to the "Sign-in method" tab
4. Click "Email/Password" and enable it
5. Click "Save"

## Step 4: Configure Your Project

### Update Firebase Configuration

1. In your Firebase project console, click the gear icon (⚙️) next to "Project Overview"
2. Select "Project settings"
3. Scroll down to "Your apps" section
4. Click the web icon (</>)
5. Register your app with a nickname (e.g., "fitcoach-web")
6. Copy the firebaseConfig object

### Update Your HTML File

Replace the placeholder configuration in your `index.html` file:

```javascript
const firebaseConfig = {
    apiKey: "your-actual-api-key",
    authDomain: "your-actual-project-id.firebaseapp.com",
    projectId: "your-actual-project-id",
    storageBucket: "your-actual-project-id.appspot.com",
    messagingSenderId: "your-actual-messaging-sender-id",
    appId: "your-actual-app-id"
};
```

### Update .firebaserc

Replace "your-firebase-project-id" in the `.firebaserc` file with your actual Firebase project ID.

## Step 5: Install Dependencies

In your project directory, run:

```bash
npm install
```

## Step 6: Login to Firebase

```bash
firebase login
```

This will open your browser to authenticate with your Google account.

## Step 7: Initialize Firebase in Your Project

```bash
firebase init
```

When prompted:
- Select "Hosting" and "Firestore"
- Choose your project
- For public directory, enter "." (current directory)
- Configure as a single-page app: "Yes"
- Don't overwrite index.html: "No"

## Step 8: Test Locally

```bash
npm run dev
# or
firebase serve
```

Your website will be available at `http://localhost:5000`

## Step 9: Deploy to Firebase

```bash
npm run deploy
# or
firebase deploy
```

Your website will be live at `https://your-project-id.web.app`

## Step 10: Set Up Firestore Security Rules

1. In Firebase Console, go to Firestore Database
2. Click "Rules" tab
3. Replace the rules with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /consultations/{document} {
      allow write: if true;  // Anyone can submit consultation requests
      allow read: if request.auth != null && 
        (request.auth.token.email == 'admin@fitcoach.com' || 
         request.auth.token.email.matches('.*@fitcoach.com'));  // Admin users can read
    }
    match /users/{document} {
      allow write: if request.auth != null && request.auth.uid == resource.data.uid;
      allow read: if request.auth != null && request.auth.uid == resource.data.uid;
    }
  }
}
```

4. Click "Publish"

## Step 11: View Contact Form Submissions

1. In Firebase Console, go to Firestore Database
2. You'll see a "consultations" collection
3. Each form submission will appear as a document with:
   - name, email, phone, goals, message
   - timestamp (when submitted)
   - status (set to "new")
   - userId (if user is logged in)
   - userEmail (user's email)

## Step 12: View User Accounts

1. In Firebase Console, go to Authentication
2. Click "Users" tab to see all registered users
3. You can also view user data in Firestore under the "users" collection

## Step 13: Set Up Admin Dashboard

### Create Admin User
1. In Firebase Console, go to Authentication
2. Click "Users" tab
3. Click "Add user"
4. Create an admin account with email ending in `@fitcoach.com` (e.g., `admin@fitcoach.com`)
5. Set a secure password

### Access Admin Dashboard
1. Go to your website: `https://your-project-id.web.app`
2. Login with your admin account
3. You'll see an "Admin Dashboard" link in the navigation
4. Click it to access the admin panel at `https://your-project-id.web.app/admin.html`

### Admin Dashboard Features
- View all consultation requests
- Update consultation status (New → Contacted → Scheduled → Completed)
- Add notes to consultations
- Filter consultations by status
- View detailed client information
- Real-time statistics dashboard

## Custom Domain (Optional)

1. In Firebase Console, go to Hosting
2. Click "Add custom domain"
3. Follow the instructions to verify your domain
4. Update your DNS settings as instructed

## Environment Variables (Optional)

For better security, you can use environment variables:

1. Create a `.env` file (add to .gitignore)
2. Store your Firebase config there
3. Use a build process to inject them

## Troubleshooting

### Common Issues:

1. **"Firebase not defined" error**
   - Make sure Firebase SDK is loaded before your script
   - Check that the configuration is correct

2. **Form submissions not appearing in Firestore**
   - Check Firestore security rules
   - Verify the collection name is "consultations"
   - Check browser console for errors

3. **Deployment fails**
   - Make sure you're logged in: `firebase login`
   - Check that your project ID is correct in `.firebaserc`
   - Ensure all files are in the correct directory

### Useful Commands:

```bash
# Check Firebase CLI version
firebase --version

# List your projects
firebase projects:list

# Switch projects
firebase use <project-id>

# View deployment history
firebase hosting:channel:list

# Rollback to previous deployment
firebase hosting:clone <site>:live:<version> <site>:live
```

## Next Steps

1. **Analytics**: Enable Google Analytics in Firebase Console
2. **Performance**: Monitor your site's performance in Firebase Console
3. **Backup**: Set up automated backups for your Firestore data
4. **Email Notifications**: Set up Cloud Functions to send email notifications for new consultations
5. **Admin Panel**: Create a simple admin panel to manage consultations

## Support

- [Firebase Documentation](https://firebase.google.com/docs)
- [Firebase Hosting Guide](https://firebase.google.com/docs/hosting)
- [Firestore Documentation](https://firebase.google.com/docs/firestore)

Your FitCoach website is now live with Firebase hosting and a functional contact form that saves submissions to Firestore!
