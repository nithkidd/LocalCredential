class Passkey {
  final String title;
  final String username;
  final Object icon;
  final DateTime createdDateTime;
  final Uri websiteUrl;
  final DateTime modifiedDateTime;
  final String? notes;

  Passkey({
    required this.title,
    required this.username,
    required this.createdDateTime,
    required this.websiteUrl,
    required this.modifiedDateTime,
    this.notes, 
    required this.icon,
  });
}
