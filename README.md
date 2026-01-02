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
