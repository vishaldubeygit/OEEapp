# OEE Dashboard

A comprehensive OEE (Overall Equipment Effectiveness) Dashboard application built with Flutter, featuring a dark-themed UI, real-time data visualization, and an Express.js backend.

## Overview

This project consists of two main parts:
1.  **Frontend**: A Flutter application (`lib/`) providing a rich user interface with charts, tables, and interactive metric cards.
2.  **Backend**: A lightweight Node.js/Express server (`backend/`) that provides mock data via REST APIs.

## Features

- **Real-time Dashboard**: Interactive charts and metric cards (AE, PE, QE).
- **Backend Integration**: Fetches OEE data and machine lists from a local Express server.
- **Dynamic Styling**: Features "vanishing" gradient borders and vibrant color highlights (Cyan/Teal).
- **Navigation**: Custom bottom navigation and a welcome screen entry point.
- **Interactive Header**: Machine selection, Partial OEE dropdowns, and live status indicators.

## Prerequisites

- **Flutter SDK**: [Install Flutter](https://docs.flutter.dev/get-started/install)
- **Node.js & npm**: [Install Node.js](https://nodejs.org/) (for the backend)

## Setup Instructions

### 1. Start the Backend Server

The Flutter app relies on the backend to fetch data. You must start the server first.

1.  Navigate to the `backend` directory:
    ```bash
    cd backend
    ```
2.  Install dependencies:
    ```bash
    npm install
    ```
3.  Start the server:
    ```bash
    npm start
    ```
    The server will run at `http://localhost:3000`.
    - **API Endpoint**: `http://localhost:3000/api/oee` (Returns dashboard data)
    - **Machines Endpoint**: `http://localhost:3000/api/machines`

### 2. Run the Flutter App

Once the backend is running, you can launch the Flutter application.

1.  Open a new terminal and navigate to the project root (where `pubspec.yaml` is located).
2.  Get Flutter dependencies:
    ```bash
    flutter pub get
    ```
3.  Run the app:
    ```bash
    flutter run
    ```

**Note for Android Emulators**:
If running on an Android emulator, ensure the `OEEService` in `lib/services/oee_service.dart` is using `http://10.0.2.2:3000` instead of `localhost`. The current configuration is optimized for iOS Simulators and Chrome.

## Project Structure

- **`backend/`**: Contains `server.js` and `package.json` for the API server.
- **`lib/`**:
    - **`constants/`**: App-wide constants (Colors, Strings).
    - **`models/`**: Data models (`OEEDataModel`, `TableRowModel`) with JSON parsing.
    - **`screens/`**: UI Screens (`WelcomeScreen`, `HomeScreen`, `ChartViewScreen`).
    - **`services/`**: `OEEService` responsible for HTTP API calls.
    - **`widgets/`**: Reusable UI components (`HeaderWidget`, `MetricCardWidget`, `LineChartWidget`, etc.).

## API Integration

The app uses the `http` package to communicate with the backend.
- The `OEEService` fetches JSON data from the backend.
- Data is parsed using `fromJson` factory methods in the models.
- The UI reacts to data changes using `GetX` state management.
# OEEapp
