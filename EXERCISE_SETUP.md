# FitCoach Exercise Management System

## Overview
The FitCoach admin panel now includes a comprehensive exercise management system that allows admins to assign exercises to clients with video support.

## Features

### Admin Panel (admin.html)
- **Exercise Management Section**: Navigate to "Exercises" in the sidebar
- **Add Exercises to Clients**: Click "Add Exercise to Client" button
- **Exercise Categories**: Chest, Biceps, Triceps, Shoulders, Back, Legs, Abs, Cardio
- **Video Support**: Each exercise can have an associated video file
- **Exercise Details**: Sets, reps, descriptions, and notes
- **Status Management**: Active, Completed, Paused
- **View/Edit/Delete**: Full CRUD operations for exercises

### Client Dashboard (client.html)
- **View Assigned Exercises**: Clients can see exercises assigned by their trainer
- **Video Playback**: Watch exercise demonstration videos
- **Progress Tracking**: Mark exercises as completed
- **Exercise Details**: View sets, reps, and descriptions

## Setup Instructions

### 1. Video Files
Create a `videos` folder in your project directory and place exercise videos there:
```
gyma/
├── videos/
│   ├── chest_exercise.mp4
│   ├── bicep_curls.mp4
│   ├── push_ups.mp4
│   └── ...
├── admin.html
├── client.html
└── ...
```

### 2. Adding Exercises
1. Login to admin panel (admin@fitcoach.com)
2. Navigate to "Exercises" section
3. Click "Add Exercise to Client"
4. Fill in the form:
   - Select client
   - Enter exercise name
   - Choose category
   - Enter video filename (e.g., "chest_exercise.mp4")
   - Set number of sets and reps
   - Add description and notes
5. Click "Add Exercise"

### 3. Video File Naming
When adding exercises, use the exact filename of your video:
- Example: If your video is named `chest_press.mp4`, enter `chest_press.mp4` in the video field
- The system will look for the video in the `videos/` folder
- Supported formats: MP4, WebM, OGG

### 4. Client Access
Clients can access their assigned exercises by:
1. Opening client.html
2. Logging in with their credentials
3. Viewing exercises in the "My Exercises" section
4. Clicking "Watch Video" to see exercise demonstrations

## Exercise Categories

### Chest Exercises
- Push-ups
- Bench Press
- Chest Flyes
- Dumbbell Press

### Biceps Exercises
- Bicep Curls
- Hammer Curls
- Preacher Curls
- Concentration Curls

### Triceps Exercises
- Tricep Dips
- Overhead Extensions
- Push-downs
- Diamond Push-ups

### Shoulders Exercises
- Shoulder Press
- Lateral Raises
- Front Raises
- Rear Delt Flyes

### Back Exercises
- Pull-ups
- Rows
- Deadlifts
- Lat Pulldowns

### Legs Exercises
- Squats
- Lunges
- Leg Press
- Calf Raises

### Abs Exercises
- Crunches
- Planks
- Leg Raises
- Russian Twists

### Cardio Exercises
- Running
- Cycling
- Jump Rope
- Burpees

## Database Structure

The exercises are stored in Firebase with the following structure:
```javascript
{
  clientId: "client_document_id",
  clientUid: "firebase_auth_uid",
  clientName: "Client Name",
  clientEmail: "client@example.com",
  exerciseName: "Push-ups",
  category: "chest",
  videoFile: "push_ups.mp4",
  sets: 3,
  reps: 12,
  description: "Standard push-ups for chest development",
  notes: "Focus on proper form",
  status: "active", // active, completed, paused
  createdAt: "2024-01-01T00:00:00.000Z",
  updatedAt: "2024-01-01T00:00:00.000Z"
}
```

## Troubleshooting

### Video Not Playing
1. Check that the video file exists in the `videos/` folder
2. Verify the filename matches exactly (case-sensitive)
3. Ensure the video format is supported (MP4 recommended)
4. Check browser console for errors

### Exercise Not Showing for Client
1. Verify the client UID matches between admin and client
2. Check that the exercise status is "active"
3. Ensure the client is logged in with the correct account

### Admin Can't Add Exercises
1. Verify admin login credentials
2. Check Firebase connection
3. Ensure client exists in the database

## Security Notes
- Only admins can add/edit/delete exercises
- Clients can only view their own assigned exercises
- Video files should be placed in the videos folder for security
- Exercise data is stored securely in Firebase

## Future Enhancements
- Exercise progress tracking
- Workout scheduling
- Exercise history
- Performance analytics
- Mobile app integration
