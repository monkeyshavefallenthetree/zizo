# Quick Admin Setup Guide

## 🚀 Quick Start for Admin Dashboard

### 1. Create Admin User in Firebase Console

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project (`gyma-249b7`)
3. Click "Authentication" in the left sidebar
4. Click "Users" tab
5. Click "Add user"
6. Enter:
   - **Email**: `admin@fitcoach.com`
   - **Password**: Choose a strong password (e.g., `Admin123!`)
7. Click "Add user"

### 2. Access Your Website

1. Go to your deployed website: `https://gyma-249b7.web.app`
2. Click "Login" in the navigation
3. Login with:
   - **Email**: `admin@fitcoach.com`
   - **Password**: The password you set above

### 3. Access Admin Dashboard

1. After logging in, you'll see "Admin Dashboard" in the navigation
2. Click "Admin Dashboard" to access the admin panel
3. Or go directly to: `https://gyma-249b7.web.app/admin.html`

## 🔧 Admin Dashboard Features

### 📊 Dashboard Overview
- **Total Consultations**: All consultation requests
- **New Requests**: Pending consultations
- **Scheduled**: Consultations that have been scheduled
- **Completed**: Finished consultations

### 📋 Consultation Management
- **View Details**: Click "View" to see full client information
- **Update Status**: Click "Update" to change consultation status
- **Add Notes**: Add internal notes about each consultation
- **Filter**: Filter consultations by status

### 📈 Status Workflow
1. **New** → Initial consultation request
2. **Contacted** → You've reached out to the client
3. **Scheduled** → Consultation has been scheduled
4. **Completed** → Consultation is finished

## 🔒 Security Notes

- Only users with emails ending in `@fitcoach.com` can access the admin dashboard
- All consultation data is stored securely in Firebase Firestore
- Admin actions are logged and tracked

## 🆘 Troubleshooting

### Can't Access Admin Dashboard?
1. Make sure you're logged in with an admin email (`@fitcoach.com`)
2. Check that the admin user was created in Firebase Console
3. Try refreshing the page

### No Consultations Showing?
1. Check that Firestore Database is enabled
2. Verify the security rules allow admin read access
3. Make sure consultations are being submitted from the main website

### Need Help?
- Check the main `FIREBASE_SETUP.md` file for detailed instructions
- Review Firebase Console for any error messages
- Ensure all Firebase services are properly configured

## 📱 Mobile Access

The admin dashboard is fully responsive and works on:
- Desktop computers
- Tablets
- Mobile phones

## 🔄 Real-time Updates

The dashboard automatically refreshes data and shows:
- New consultation requests in real-time
- Updated status changes
- Live statistics

---

**Your FitCoach admin dashboard is now ready to manage client consultations! 🎉**
