<div align="center">

  <img src="assets/images/chat.png" alt="Flutter Chat Logo" width="120" />

  # 💬 Flutter Chat App

  **A modern, full-featured real-time chat application built with Flutter, Firebase, and Supabase.**

  [![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
  [![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com)
  [![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)](https://supabase.com)
  [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

</div>

---

## 🎬 App Demo

Experience the app in action: seamless authentication, dynamic message grouping, user profile pictures, and real-time synchronization.

<div align="center">
  <video src="assets/videos/chat%20app.mp4" width="320" height="640" controls="controls" muted="muted">
    Your browser does not support the video tag.
  </video>

  <p><i>📱 Video Preview: Real-time messaging, smart message bubbles, and camera image upload</i></p>
</div>

> [!TIP]
> **To display your video on GitHub:**
> 1. **Option A (Repository File)**: Add your recorded screen recording as `demo.mp4` in the `assets/videos/` folder and push to GitHub.
> 2. **Option B (GitHub Assets)**: Drag & drop your `.mp4` file directly into the GitHub web README editor, which generates a direct link:
>    ```markdown
>    https://github.com/user-attachments/assets/<your-video-uuid>.mp4
>    ```

---

## ✨ Features

- **🔐 Robust Authentication**:
  - Secure email & password sign-up and login powered by **Firebase Authentication**.
  - Persistent auth state stream (`authStateChanges()`) with custom splash screen during verification.
  - Comprehensive form validation (email format, minimum username length, secure passwords).

- **⚡ Real-Time Messaging**:
  - Live chat synchronization backed by **Cloud Firestore**.
  - Messages stream in real-time, ordered chronologically with seamless reversed scrolling.

- **💬 Intelligent Message Bubble Sequence**:
  - **Sequential Grouping**: Consecutive messages from the same user are visually grouped together.
  - **Dynamic Headers & Avatars**: Shows the sender's avatar, username, and speaking tail on the first message (`MessageBubble.first`), with clean, compact spacing for subsequent messages (`MessageBubble.next`).
  - **Sender Awareness**: Distinct alignment and color schemes for sent messages (right-aligned) vs. received messages (left-aligned).

- **📸 Profile Avatar Capture & Cloud Storage**:
  - Camera integration using `image_picker` to snap profile photos during registration.
  - Efficient image compression before upload.
  - Fast, scalable profile image hosting with **Supabase Storage** (`user_images` bucket).

- **🔔 Push Notifications**:
  - Integrated with **Firebase Cloud Messaging (FCM)** for background and push notification readiness.

---

## 🛠️ Tech Stack & Architecture

| Layer | Technology | Description |
| :--- | :--- | :--- |
| **Framework** | [Flutter](https://flutter.dev) (v3.13+) | Cross-platform UI toolkit |
| **Language** | [Dart](https://dart.dev) | Object-oriented client-optimized language |
| **Authentication** | [Firebase Auth](https://firebase.google.com/docs/auth) | User registration, session management & login |
| **Database** | [Cloud Firestore](https://firebase.google.com/docs/firestore) | Real-time NoSQL message store & user metadata |
| **Media Storage** | [Supabase Storage](https://supabase.com/storage) | High-speed object storage for user profile images |
| **Push Notifications** | [Firebase Cloud Messaging](https://firebase.google.com/docs/cloud-messaging) | Cloud messaging infrastructure |
| **Hardware Access** | [image_picker](https://pub.dev/packages/image_picker) | Camera access for capturing avatar photos |

---

## 📂 Project Structure

```text
flutter_chat_app/
├── assets/
│   ├── images/
│   │   └── chat.png               # App logo and branding
│   └── videos/
│       ├── .gitkeep
│       └── demo.mp4               # (Place your MP4 demo video here)
├── lib/
│   ├── firebase_options.dart      # Auto-generated Firebase configurations
│   ├── main.dart                  # App entry point, theme & auth gatekeeper
│   ├── screens/
│   │   ├── auth.dart              # Login & Registration screen with image picker
│   │   ├── chat.dart              # Main Chat view scaffold & app bar actions
│   │   └── splash_screen.dart     # Loading screen while verifying auth session
│   └── widgets/
│       ├── chat_messages.dart     # Firestore StreamBuilder & message list builder
│       ├── image_picker.dart      # Camera picker widget with avatar preview
│       ├── message_bubble.dart    # Custom styled chat bubbles (first & next)
│       └── new_messages.dart      # Bottom message input bar & send handler
├── pubspec.yaml                   # Dependencies and asset declarations
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

Ensure you have the following installed on your development machine:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>= 3.13.0`)
- [Dart SDK](https://dart.dev/get-dart)
- An Android Emulator, iOS Simulator, or physical device connected
- [Firebase CLI](https://firebase.google.com/docs/cli)
- A [Supabase](https://supabase.com) account

---

### Installation & Setup

1. **Clone the repository**:
   ```bash
   git clone https://github.com/<your-username>/flutter_chat_app.git
   cd flutter_chat_app
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Firebase Configuration**:
   - Create a project on the [Firebase Console](https://console.firebase.google.com/).
   - Enable **Authentication** (Email/Password).
   - Create a **Cloud Firestore** database.
   - Run the FlutterFire CLI to configure your app:
     ```bash
     flutterfire configure
     ```
   - This will generate or update `lib/firebase_options.dart`.

4. **Supabase Configuration**:
   - Create a new project on [Supabase](https://supabase.com).
   - In Supabase Storage, create a public bucket named `user_images`.
   - Update your Supabase URL and anonymous key in `lib/main.dart`:
     ```dart
     await Supabase.initialize(
       url: 'YOUR_SUPABASE_URL',
       publishableKey: 'YOUR_SUPABASE_ANON_KEY',
     );
     ```

5. **Run the App**:
   ```bash
   flutter run
   ```

---

## 🗄️ Database & Storage Structure

### Firestore Collections

- **`users` Collection**:
  ```json
  {
    "user-name": "JohnDoe",
    "email": "johndoe@example.com",
    "imageurl": "https://<supabase-url>/storage/v1/object/public/user_images/<uid>.jpg"
  }
  ```

- **`chat` Collection**:
  ```json
  {
    "text": "Hello world!",
    "createdAt": "2026-11-28T14:30:00Z",
    "userId": "firebase_user_uid",
    "username": "JohnDoe",
    "userImage": "https://<supabase-url>/storage/v1/object/public/user_images/<uid>.jpg"
  }
  ```

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/<your-username>/flutter_chat_app/issues).

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
