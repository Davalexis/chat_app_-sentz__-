import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sentz__/auth/model/user_model.dart';

/// A service class that handles Firestore operations related to user data.
///
/// This class provides methods for saving and fetching user data from the
/// Cloud Firestore database.
class FirestoreUserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Saves the user's data to Firestore.
  ///
  /// This method creates or updates a user document in the 'users' collection.
  /// The `SetOptions(merge: true)` ensures that if the document already exists,
  /// the new data is merged with the existing data.
  Future<void> saveUser(UserModel user) async {
    await _firestore.collection('users').doc(user.uid).set(user.toMap(), SetOptions(merge: true));
  }

  /// Fetches a user's data from Firestore.
  ///
  /// This method retrieves a user document from the 'users' collection based on
  /// the provided [uid].
  ///
  /// Returns a [UserModel] object if the user is found, otherwise returns null.
  Future<UserModel?> fetchUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()!);
    }
    return null;
  }
}
