enum CredentialType { website, app, wifi }

class CredentialRecord {
  final String id;
  final CredentialType type;
  final String title;
  final String? username;
  final String? websiteUrl;
  final String? securityType;
  final String? privateWifiAddress;
  final String encryptedSecret;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CredentialRecord({
    required this.id,
    required this.type,
    required this.title,
    this.username,
    this.websiteUrl,
    this.securityType,
    this.privateWifiAddress,
    required this.encryptedSecret,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
}
