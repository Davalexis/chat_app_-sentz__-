# 🗂️ PLAN.md — Google Sign-In Authentication Flow (Flutter + Riverpod + Firebase)

---

## 🧭 Overview

This plan outlines the **step-by-step implementation roadmap** for the **Google Sign-In authentication feature** using  
**Flutter**, **Riverpod**, **Firebase Authentication**, **Cloud Firestore**, and **Flutter Linter**.  

It is based on the **PRD.md** document and follows the defined modular folder structure:
lib/
┣ auth/
┣ service/
┣ controller/
┣ view/
┗ model/

yaml
Copy code

---

## ⚙️ Phase 1: Project Setup

### 🎯 Objective
Initialize the Flutter project, configure Firebase, and enforce linting rules.

### ✅ Tasks
- [ ] Create new Flutter project using latest stable channel.
- [ ] Add dependencies to `pubspec.yaml`:
  ```yaml
  dependencies:
    flutter:
      sdk: flutter
    firebase_core: ^x.x.x
    firebase_auth: ^x.x.x
    google_sign_in: ^x.x.x
    cloud_firestore: ^x.x.x
    flutter_riverpod: ^x.x.x
  dev_dependencies:
    flutter_lints: ^x.x.x
 Run flutterfire configure to link the Firebase project.

 Add SHA-1 and SHA-256 keys in Firebase Console for Android.

 Add google-services.json (Android) and GoogleService-Info.plist (iOS).

 Initialize Firebase in main.dart before runApp().

 Wrap app in ProviderScope() for Riverpod.

 Create analysis_options.yaml using flutter_lints as base and customize rules (strict mode).

📁 Deliverables
Firebase integrated Flutter app with Riverpod ready.

Linter active and verified with flutter analyze.

🔒 Phase 2: Model Layer (Data Schema)
🎯 Objective
Define the core data model for authenticated users.

✅ Tasks
 Create model/user_model.dart

 Define UserModel with:

uid, email, displayName, photoUrl

toMap() and fromMap() methods

 (Optional) Create auth_state.dart enum for authentication states:

dart
Copy code
enum AuthStatus { unknown, authenticated, unauthenticated }
📁 Deliverables
Typed and serializable UserModel.

Centralized user data structure for Firestore and controllers.

☁️ Phase 3: Service Layer
🎯 Objective
Implement FirebaseAuth, Google Sign-In, and Firestore user service logic.

✅ Tasks
AuthService

 File: service/auth_service.dart

 Implement signInWithGoogle():

Use GoogleSignIn().signIn()

Get GoogleSignInAuthentication

Create AuthCredential via GoogleAuthProvider.credential()

Sign in using FirebaseAuth.instance.signInWithCredential()

 Implement signOut() to handle both Firebase and Google sign-out.

FirestoreUserService

 File: service/firestore_user_service.dart

 On successful sign-in:

Check if user document exists in /users/{uid}

If not, create with data from UserModel.toMap()

If exists, update fields if necessary

 Expose methods saveUser() and fetchUser()

📁 Deliverables
Two service classes: AuthService, FirestoreUserService

Verified Google Sign-In returning Firebase user credentials.

🧠 Phase 4: Controller Layer (Riverpod)
🎯 Objective
Create Riverpod providers and controllers to manage authentication state and trigger service actions.

✅ Tasks
 File: controller/auth_controller.dart

 Implement AuthController using NotifierProvider:

dart
Copy code
final authControllerProvider = NotifierProvider<AuthController, AsyncValue<UserModel?>>(
  AuthController.new,
);
 Methods:

signInWithGoogle(): handles loading/error state, calls AuthService + FirestoreUserService.

signOut(): clears user session.

 Add a StreamProvider for real-time Firebase auth state:

dart
Copy code
final authStateProvider = StreamProvider<User?>(
  (ref) => FirebaseAuth.instance.authStateChanges(),
);
 Handle exceptions with a helper in auth/auth_exceptions.dart.

📁 Deliverables
Riverpod state management ready and reactive.

AuthController orchestrates between services and UI views.

🖼️ Phase 5: View Layer (UI Screens)
🎯 Objective
Build clean, reactive UI screens that respond to authentication state.

✅ Tasks
AuthGate View

 File: view/auth_gate.dart

 Watches authStateProvider

 Navigates:

Authenticated → HomeView

Unauthenticated → LoginView

LoginView

 File: view/login_view.dart

 Display Google-branded button.

 On press → ref.read(authControllerProvider.notifier).signInWithGoogle().

 Show loading indicator if state is AsyncLoading.

HomeView

 File: view/home_view.dart

 Show user info (name, email, photo).

 Provide “Sign Out” button → triggers authController.signOut().

📁 Deliverables
Functional Login and Home screens.

Seamless navigation based on real-time auth state.

🧩 Phase 6: Auth Folder & Exception Handling
🎯 Objective
Centralize reusable auth-related definitions.

✅ Tasks
 File: auth/auth_exceptions.dart

Define classes like SignInFailure, SignOutFailure.

Map Firebase exceptions to user-friendly messages.

 File: auth/constants.dart (optional)

Define string constants like Firestore collection names.

📁 Deliverables
Centralized and reusable exception + constant management.

🧪 Phase 7: Testing & Linting Validation
🎯 Objective
Validate all core functionalities and enforce code quality.

✅ Tasks
 Run flutter analyze — ensure 0 warnings.

 Write unit tests:

Mock AuthService and FirestoreUserService.

Test AuthController.signInWithGoogle() and signOut().

 Manually test:

Login

Logout

Auto-login

Firestore record creation/update

 Confirm error handling with invalid credentials.

📁 Deliverables
All code passes linter and manual tests.

Auth feature verified end-to-end.

🚀 Phase 8: Deployment Readiness
🎯 Objective
Finalize configurations for production.

✅ Tasks
 Verify Firebase production project linked.

 Configure proper Firestore Security Rules:

json
Copy code
match /users/{userId} {
  allow read, write: if request.auth.uid == userId;
}
 Confirm release SHA certificates in Firebase.

 Test release build (flutter build apk / flutter build appbundle).

📁 Deliverables
Production-ready Google Sign-In authentication.

Secure Firestore user data management.

🧭 Phase 9: Future Extensions
🎯 Objective
Prepare for scalability and future integrations.

🧩 Planned Enhancements
 Add Apple and Email/Password sign-in.

 Add UserProfileController for profile edits.

 Integrate Firebase Analytics for user tracking.

 Add local caching for offline support.

 Write integration tests using flutter_test.

✅ Success Criteria Summary
Requirement	Status
Google Sign-In Works	☐
User Data Stored in Firestore	☐
Auto Login Works	☐
Sign Out Works	☐
Linter Passes	☐
Architecture Follows PRD	☐
Firebase Rules Applied	☐
App Ready for Release	☐

🧩 Final Output Deliverables
/auth/ — auth exceptions and constants

/service/ — Firebase and Google integration

/controller/ — Riverpod logic

/view/ — UI screens and routing

/model/ — User data schema

All code passes Flutter linter with 0 warnings

Firebase Auth & Firestore fully functional