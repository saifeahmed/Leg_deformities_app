class AppUser {
  final String uid;
  final String? name;
  final String? email;

  const AppUser({required this.uid, this.name, this.email});

  factory AppUser.fromMap(String uid, Map<String, dynamic>? data) {
    return AppUser(
      uid: uid,
      name: data?['name'] as String?,
      email: data?['email'] as String?,
    );
  }
}
