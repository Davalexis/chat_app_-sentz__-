/// Represents the data model for a user in the application.
///
/// This class is used to create a typed representation of user data,
/// which is particularly useful when interacting with Firestore.
class UserModel {
  /// The unique identifier for the user, typically provided by Firebase Auth.
  final String uid;

  /// The user's email address.
  final String? email;

  /// The user's display name.
  final String? displayName;

  /// The URL for the user's profile photo.
  final String? photoUrl;

  /// Creates a new [UserModel] instance.
  UserModel({required this.uid, this.email, this.displayName, this.photoUrl});

  /// Converts the [UserModel] instance to a [Map].
  ///
  /// This is useful for writing data to Firestore, which stores data in a
  /// map-like format.
  Map<String, dynamic> toMap() => {
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'photoUrl': photoUrl,
  };

  /// Creates a [UserModel] instance from a [Map].
  ///
  /// This is useful for reading data from Firestore and converting it into a
  /// typed [UserModel] object.
  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    uid: map['uid'],
    email: map['email'],
    displayName: map['displayName'],
    photoUrl: map['photoUrl'],
  );
}
