import 'dart:convert';

import 'package:localcredential/domain/credential_repository.dart';
import 'package:localcredential/model/credential.dart';

class FakeCredentialRepository implements CredentialRepository {
  FakeCredentialRepository()
    : _records = [
        CredentialRecord(
          id: 'cred_google',
          type: CredentialType.website,
          title: 'Google',
          username: 'nith@gmail.com',
          websiteUrl: 'https://accounts.google.com',
          securityType: null,
          privateWifiAddress: null,
          encryptedSecret: _fakeEncrypt('main-google-password'),
          notes: 'Primary email account',
          createdAt: DateTime(2026, 3, 1, 8, 0),
          updatedAt: DateTime(2026, 3, 18, 9, 30),
        ),
        CredentialRecord(
          id: 'cred_github',
          type: CredentialType.app,
          title: 'GitHub',
          username: 'nithkidd',
          websiteUrl: 'https://github.com',
          securityType: null,
          privateWifiAddress: null,
          encryptedSecret: _fakeEncrypt('github-personal-access'),
          notes: 'Personal projects',
          createdAt: DateTime(2026, 3, 5, 10, 0),
          updatedAt: DateTime(2026, 3, 19, 20, 15),
        ),
        CredentialRecord(
          id: 'cred_home_wifi',
          type: CredentialType.wifi,
          title: 'Home WiFi',
          username: null,
          websiteUrl: null,
          securityType: 'WPA2',
          privateWifiAddress: 'Off',
          encryptedSecret: _fakeEncrypt('home12345'),
          notes: 'Main router',
          createdAt: DateTime(2026, 2, 25, 18, 0),
          updatedAt: DateTime(2026, 3, 10, 7, 45),
        ),
      ];

  final List<CredentialRecord> _records;

  @override
  Future<List<CredentialRecord>> getAll() async {
    return List.unmodifiable(_records);
  }

  @override
  Future<void> save(CredentialRecord record) async {
    final index = _records.indexWhere((item) => item.id == record.id);

    if (index == -1) {
      _records.add(record);
      return;
    }

    _records[index] = record;
  }

  @override
  Future<void> delete(String id) async {
    _records.removeWhere((item) => item.id == id);
  }

  @override
  Future<String> revealSecret(String id) async {
    final record = _records.where((item) => item.id == id).firstOrNull;
    if (record == null) {
      throw StateError('Credential not found: $id');
    }

    return _fakeDecrypt(record.encryptedSecret);
  }

  static String _fakeEncrypt(String value) {
    return base64Encode(utf8.encode(value));
  }

  static String _fakeDecrypt(String value) {
    return utf8.decode(base64Decode(value));
  }

}
