# Vita-Med 🏥

Vita-Med is a modern, high-performance healthcare management application built with **Flutter**. It provides a seamless experience for managing medical records, professional consultations, and patient data, leveraging the power of **Firebase** for real-time data synchronization and secure authentication.

## 🚀 Key Features

- **User Authentication**: Secure login and registration powered by Firebase Auth.
- **Patient Dashboard**: Real-time management of medical history and appointments using Cloud Firestore.
- **State Management**: Robust and reactive state handling using the **GetX** ecosystem.
- **Modern UI**: Clean, intuitive interface with smooth animations (Lottie integration).
- **Cross-Platform**: Designed to run efficiently on Android, iOS, Web, and Desktop.

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev)
- **State Management**: [GetX](https://pub.dev/packages/get)
- **Backend Services**: [Firebase](https://firebase.google.com) (Auth, Firestore)
- **Networking**: [http](https://pub.dev/packages/http)
- **Animations**: [Lottie](https://pub.dev/packages/lottie)

## 📦 Getting Started

### Prerequisites

- Flutter SDK (^3.9.2)
- Android Studio / VS Code
- A Firebase Project

### Setup Instructions

1.  **Clone the Repository**:
    ```bash
    git clone https://github.com/your-username/vita_med.git
    cd vita_med
    ```

2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Configure Firebase**:
    - Create a project on the [Firebase Console](https://console.firebase.google.com/).
    - Replace the placeholders in `lib/firebase_options.dart` with your actual Firebase configuration keys.
    - Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) to their respective directories.

4.  **Run the App**:
    ```bash
    flutter run
    ```
---

