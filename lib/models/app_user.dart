/// The signed-in user, saved in Firestore under `users/{uid}`.
class AppUser {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;

  const AppUser({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl,
  });

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'photoUrl': photoUrl,
      };
}
