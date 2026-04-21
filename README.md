# Expense Tracker App

A full-stack mobile application built with **Flutter** (frontend) and **Node.js/MongoDB** (backend) to track daily expenses and provide smart spending insights.

## Getting Started

### 1. Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Node.js](https://nodejs.org/en)
- [MongoDB](https://www.mongodb.com/try/download/community) (Local or Atlas)

### 2. Backend Setup (Server)

1. Navigate to the `Server` directory.
2. Install dependencies:
   ```bash
   npm install
   ```
3. Create a `.env` file and add your MongoDB connection string:
   ```env
   MongoURI=mongodb://localhost:27017/expense_tracker
   ```
4. Start the server:
   ```bash
   npm start
   ```

### 3. Frontend Setup (Client)

1. Navigate to the `Client` directory.
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

---

## Architecture and Approach

### Architecture

- **Client-Server Separation**: The project is cleanly divided into a `Client` (mobile app) and a `Server` (REST API). This allows for independent scaling and easier maintenance.
- **Service-less logic**: For simplicity and ease of learning, network logic is kept directly within the screen states, removing unnecessary layers of abstraction for a "Simple Expense Tracker".
- **Material 3**: The app uses Material 3 design principles for a modern, fluid user interface.

### Backend Choice

- **Node.js & Express**: Chosen for its fast development cycle and non-blocking I/O, which is perfect for mobile API backends.
- **MongoDB & Mongoose**: A NoSQL database was selected to handle the flexible nature of expense data and to work seamlessly with JSON-based responses in Flutter.

---

## Assumptions and Trade-offs

- **Networking**: Assumed local development. For Android emulators, the app connects to `10.0.2.2`.
- **Single-User Model**: This version assumes a single device per database (ideal for a basic assignment). Multi-user authentication can be added as a layer on top.
- **Local Persistence**: The app focuses on real-time server persistence. If the server is offline, the app suggests a "Try Again" action rather than local SQLite caching.

---

## Smart Insights

The app provides a **Top Category** insight. It calculates where the most money is being spent across all categories and alerts the user on the Insights screen.
