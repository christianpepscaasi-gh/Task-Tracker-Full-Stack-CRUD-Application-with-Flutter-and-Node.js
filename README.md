# 🗂 Task Tracker – Full Stack Flutter Application

A full-stack task tracking system built using **Flutter (Web & Mobile)** and a **Node.js + Express + MongoDB** backend.  
This project demonstrates clean CRUD implementation, role-based views (Admin & User), backend validation, and a modern card-based UI inspired by tools like Monday.com.

## ✨ Features

### 🔹 General
- Single Flutter codebase for **Web & Mobile**
- RESTful API with validation and error handling
- Persistent storage using MongoDB
- Clean, card-based UI with consistent styling

### 👤 User Features
- Select a user account
- Create, edit, and delete tasks
- Edit task **title and description**
- Update task status inline:
  - `pending`
  - `in_progress`
  - `done`
- View task list with real-time updates

### 👑 Admin Features
- Admin login (simple hardcoded password)
- View all users
- View tasks per user
- See task descriptions and statuses
- Delete users
- Read-only task access (no task modification)

---

## 🛠 Tech Stack

### Frontend
- **Flutter**
- Material UI
- Dart
- Supports Web & Android

### Backend
- **Node.js**
- Express.js
- MongoDB
- Mongoose
- REST API

---

## 📁 Project Structure

```txt
task-tracker/
├── frontend/
│   └── Flutter application
│       ├── lib/
│       │   ├── models/
│       │   ├── screens/
│       │   ├── services/
│       │   └── utils/
│       └── pubspec.yaml
│
├── backend/
│   ├── models/
│   ├── routes/
│   ├── controllers/
│   ├── validators/
│   └── server.js

🚀 Getting Started
🔧 Backend Setup
cd backend
npm install
npm run dev

------------------------------------------------------------

Backend runs by default on:
http://localhost:5000

📱 Flutter Setup
cd frontend
flutter pub get
flutter run

Supported Platforms

Flutter Web (Chrome / Edge)

Android Emulator / Physical Device


🌐 API Overview
Task Endpoints
POST   /api/tasks
GET    /api/tasks
GET    /api/tasks/:id
PUT    /api/tasks/:id
DELETE /api/tasks/:id
GET    /api/tasks?userId=USER_ID

Task Status Enum
pending
in_progress
done


🎨 UI Design Notes

Card-based layout with a cream background for visual separation

Bold task titles for hierarchy

Inline dropdown for task status updates

Clean admin and user dashboards

Inspired by modern task management tools (e.g. Monday.com)


🧠 Lessons & Highlights

Frontend ↔ Backend contract consistency

Handling async state and UI refresh

Debugging validation and enum mismatches

Cross-platform Flutter development

Clean separation of concerns (MVC pattern on backend)


📌 Notes

Authentication is intentionally simplified for educational purposes

Admin login uses a hardcoded password

Designed as a school / learning project, not production-ready auth
