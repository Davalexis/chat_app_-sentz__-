import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentz__/auth/model/user_model.dart';
import 'package:sentz__/auth/service/auth_service.dart';
import 'package:sentz__/auth/service/firestore_user_service.dart';

/// Provides an instance of the [AuthService] class.
final authServiceProvider = Provider((ref) => AuthService());

/// Provides an instance of the [FirestoreUserService] class.
final firestoreUserServiceProvider = Provider((ref) => FirestoreUserService());

/// The main provider for managing the authentication state.
///
/// This provider exposes the [AuthController] and its state, which is an
/// [AsyncValue<UserModel?>]. This allows the UI to react to changes in the
/// authentication state (e.g., showing a loading indicator while signing in).
final authControllerProvider = NotifierProvider<AuthController, AsyncValue<UserModel?>>(
  AuthController.new,
);

/// A stream provider that listens to the Firebase authentication state changes.
///
/// This provider is used to determine if a user is currently signed in or not.
final authStateProvider = StreamProvider<User?>(
  (ref) => FirebaseAuth.instance.authStateChanges(),
);

/// The controller responsible for managing the authentication state and logic.
///
/// This class interacts with the [AuthService] and [FirestoreUserService] to
/// perform authentication operations and manage the user's data.
class AuthController extends Notifier<AsyncValue<UserModel?>> {
  @override
  AsyncValue<UserModel?> build() {
    // Listen to the authStateProvider to automatically handle user state changes.
    ref.listen(authStateProvider, (previous, next) {
      if (next is AsyncData) {
        _handleAuthStateChange(next.value);
      }
    });
    // The initial state is null, as no user is signed in initially.
    return const AsyncValue.data(null);
  }

  /// Handles the authentication state changes from the [authStateProvider].
  ///
  /// If a user is signed in, their data is saved to Firestore and the state is
  /// updated with the user's information. If the user is signed out, the state
  /// is updated to reflect that no user is signed in.
  Future<void> _handleAuthStateChange(User? user) async {
    if (user != null) {
      final userModel = UserModel(
        uid: user.uid,
        email: user.email,
        displayName: user.displayName,
        photoUrl: user.photoURL,
      );
      await ref.read(firestoreUserServiceProvider).saveUser(userModel);
      state = AsyncValue.data(userModel);
    } else {
      state = const AsyncValue.data(null);
    }
  }

  /// Signs in the user with Google.
  ///
  /// This method sets the state to loading, then attempts to sign in with
  /// Google. If successful, the user's data is saved to Firestore and the
  /// state is updated with the user's information. If an error occurs, the
  /// state is updated with the error.
  Future<void> signInWithGoogle() async {
    state = const AsyncValue.loading();
    try {
      final userCredential = await ref.read(authServiceProvider).signInWithGoogle();
      if (userCredential.user != null) {
        final user = userCredential.user!;
        final userModel = UserModel(
          uid: user.uid,
          email: user.email,
          displayName: user.displayName,
          photoUrl: user.photoURL,
        );
        await ref.read(firestoreUserServiceProvider).saveUser(userModel);
        state = AsyncValue.data(userModel);
      } else {
        state = const AsyncValue.data(null);
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Signs out the current user.
  ///
  /// This method sets the state to loading, then attempts to sign out. If
  /// successful, the state is updated to reflect that no user is signed in.
  /// If an error occurs, the state is updated with the error.
  Future<void> signOut() async {
    state = const AsyncValue.loading();
    try {
      await ref.read(authServiceProvider).signOut();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Retries the sign-in process.
  ///
  /// This method is called when an error occurs during the sign-in process
  /// and the user wants to try again.
  void retrySignIn() {
    signInWithGoogle();
  }
}