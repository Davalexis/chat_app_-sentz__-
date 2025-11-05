import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// A service class that handles authentication-related operations.
///
/// This class encapsulates the logic for signing in with Google and signing out,
/// using the `firebase_auth` and `google_sign_in` packages.
class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// Signs in the user with their Google account.
  ///
  /// This method initiates the Google Sign-In flow and, upon successful
  /// authentication, signs the user into Firebase.
  ///
  /// Returns a [UserCredential] object containing the user's information.
  Future<UserCredential> signInWithGoogle() async {
    // Trigger the Google Sign-In flow.
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      // The user canceled the sign-in flow.
      throw Exception('Google Sign-In cancelled');
    }

    // Obtain the authentication details from the Google user.
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    // Create a Firebase credential using the Google authentication details.
    final AuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // Sign in to Firebase with the credential.
    return _firebaseAuth.signInWithCredential(credential);
  }

  /// Signs out the current user.
  ///
  /// This method signs the user out of both Firebase and Google Sign-In.
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
    await _googleSignIn.signOut();
  }
}