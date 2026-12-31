/// Minimal CoralX account profile used by the UI layer.
///
/// In demo mode a local guest profile is used. Once Firebase Auth is
/// configured, [AuthService] maps the Firebase user onto this same model.
class AppUser {
  const AppUser({
    required this.uid,
    required this.name,
    required this.email,
    this.island = 'Kavaratti',
  });

  final String uid;
  final String name;
  final String email;
  final String island;

  static const guest = AppUser(
    uid: 'guest',
    name: 'Island Guest',
    email: 'guest@coralx.app',
  );

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return 'C';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}
