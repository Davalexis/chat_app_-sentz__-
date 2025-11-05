# 🧩 PRD: Google Sign-In Authentication Flow

## 📌 Project Overview
This feature implements secure and seamless **Google Sign-In authentication** for a Flutter application using **Firebase Authentication** and **Cloud Firestore** for user data storage.  
It integrates **Riverpod** for state management and enforces **Flutter linter rules** for clean, maintainable, and scalable code.

---

## 🎯 Objective
- Allow users to **sign in** using their **Google accounts**.  
- Automatically **store user data** in Firestore upon first sign-in.  
- Maintain a **persistent login session** for returning users.  
- Enable **sign-out functionality** with real-time UI state updates.  
- Ensure **modular and testable architecture** aligned with your folder structure.

---

## 🧱 Architecture Overview

### Folder Structure
lib/
┣ auth/
┣ service/
┣ controller/
┣ view/
┗ model/


| Folder | Responsibility |
|--------|----------------|
| **auth/** | Holds shared authentication enums, constants, or exception handlers. |
| **service/** | Handles FirebaseAuth, Google Sign-In, and Firestore interactions. |
| **controller/** | Riverpod providers and controllers that manage auth state and logic. |
| **view/** | UI screens (Login, Home, AuthGate) reacting to Riverpod providers. |
| **model/** | Data classes (e.g., UserModel) for typed user info. |

---

## 🔐 Core Features

### 1. Google Sign-In
- Integrates `google_sign_in` and `firebase_auth` for user authentication.  
- Fetches user’s Google account credentials.  
- Uses FirebaseAuth to authenticate and store session persistently.

### 2. User Data Storage
- On successful login, user data (UID, name, email, photo) is stored in **Cloud Firestore** under `users/{uid}`.
- Existing users are updated if they sign in again.

### 3. Auth State Management
- Uses `StreamProvider` and `NotifierProvider` from Riverpod to listen for:
  - User auth state changes.
  - Loading / success / error states during login.
- Automatically routes user to the correct screen (login or home).

### 4. Sign-Out Flow
- Implements sign-out logic that clears Firebase session and Google session.
- Triggers Riverpod state update → reverts UI to login screen.

### 5. Auto-Login
- FirebaseAuth automatically restores the session on app restart.
- `AuthGate` view decides which screen to render.

---

## 📱 User Flow

1. **App Launch → AuthGate**
   - Checks if user is already signed in.
   - If yes → navigates to Home.
   - If no → shows Login screen.

2. **Login Screen**
   - Displays “Sign in with Google” button.
   - On tap → triggers `AuthController.signInWithGoogle()`.

3. **AuthController**
   - Calls `AuthService.signInWithGoogle()`.
   - Handles loading, success, and error states.
   - On success → saves user to Firestore → updates Riverpod state.

4. **Home Screen**
   - Displays user profile info (name, photo, email).
   - Provides “Sign Out” button.

5. **Sign Out**
   - Calls `AuthController.signOut()`.
   - Firebase signs out → Riverpod updates → shows Login screen.

---

## ⚙️ Technical Requirements

| Category | Requirement |
|-----------|--------------|
| **State Management** | Riverpod (latest stable) using `NotifierProvider` for auth logic. |
| **Firebase Services** | Firebase Auth & Cloud Firestore. |
| **Authentication Method** | Google Sign-In (`google_sign_in` + `firebase_auth`). |
| **Linting** | `flutter_lints` or a custom analysis_options.yaml enforcing best practices. |
| **Error Handling** | Custom exceptions handled in `auth/`. |
| **Data Model** | `UserModel` with serialization methods (toMap/fromMap). |
| **Navigation** | Handled via an `AuthGate` widget based on auth state. |
| **UI** | Material design with a branded Google sign-in button. |

---

## 🧩 Data Model Example

```dart
class UserModel {
  final String uid;
  final String? email;
  final String? displayName;
  final String? photoUrl;

  UserModel({
    required this.uid,
    this.email,
    this.displayName,
    this.photoUrl,
  });

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'photoUrl': photoUrl,
  };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    uid: map['uid'],
    email: map['email'],
    displayName: map['displayName'],
    photoUrl: map['photoUrl'],
  );
}

🔧 Key Files Overview
File	Responsibility
/service/auth_service.dart	Google Sign-In + Firebase Auth logic.
/service/firestore_user_service.dart	Handles Firestore user document creation/updating.
/controller/auth_controller.dart	Riverpod provider controlling auth flow.
/view/login_view.dart	Displays Google sign-in button + handles state changes.
/view/home_view.dart	Shows authenticated user profile.
/view/auth_gate.dart	Routes user to login or home screen based on auth state.
/model/user_model.dart	Defines user schema and Firestore mappings.
/auth/auth_exceptions.dart	Handles and defines clean custom auth error types.
🧠 Non-Functional Requirements
Aspect	Requirement
Performance	Authentication and Firestore calls must complete under 2s on 4G.
Security	Follow Firebase Auth and Firestore security rules (user-specific access).
Scalability	Must support future providers (Apple, Facebook) without breaking structure.
Code Quality	Must pass Flutter linter checks; zero warnings.
Maintainability	Modular, testable, loosely coupled service-controller layers.
🧩 Acceptance Criteria

✅ Users can sign in via Google.
✅ Returning users auto-login on app relaunch.
✅ User data is stored correctly in Firestore.
✅ Sign-out resets session and UI state.
✅ All code passes linter with 0 warnings.
✅ App follows defined folder architecture.