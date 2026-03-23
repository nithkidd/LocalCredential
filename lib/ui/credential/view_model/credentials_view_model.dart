import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:localcredential/domain/credential_repository.dart';
import 'package:localcredential/model/credential.dart';

enum CredentialsStatus { idle, loading, loaded, error }

class CredentialsViewModel extends ChangeNotifier {
  CredentialsViewModel(this._repository);

  final CredentialRepository _repository;

  CredentialsStatus _status = CredentialsStatus.idle;
  List<CredentialRecord> _credentials = const [];
  String? _errorMessage;

  CredentialsStatus get status => _status;
  List<CredentialRecord> get credentials => List.unmodifiable(_credentials);
  String? get errorMessage => _errorMessage;

  List<CredentialRecord> get passkeyRecords {
    return _credentials
        .where((record) {
          return record.type == CredentialType.website ||
              record.type == CredentialType.app;
        })
        .toList(growable: false);
  }

  List<CredentialRecord> get wifiRecords {
    return _credentials
        .where((record) => record.type == CredentialType.wifi)
        .toList(growable: false);
  }

  Future<void> load() async {
    _status = CredentialsStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _credentials = await _repository.getAll();
      _status = CredentialsStatus.loaded;
    } catch (error) {
      _status = CredentialsStatus.error;
      _errorMessage = error.toString();
    }

    notifyListeners();
  }

  Future<void> createCredential({
    CredentialRecord? existingCredential,
    required CredentialType type,
    required String title,
    required String secret,
    String? username,
    String? websiteUrl,
    String? securityType,
    String? privateWifiAddress,
    String? notes,
  }) async {
    final now = DateTime.now();
    final record = CredentialRecord(
      id: existingCredential?.id ?? 'cred_${now.microsecondsSinceEpoch}',
      type: type,
      title: title.trim(),
      username: _trimOrNull(username),
      websiteUrl: _trimOrNull(websiteUrl),
      securityType: _trimOrNull(securityType),
      privateWifiAddress: _trimOrNull(privateWifiAddress),
      encryptedSecret: base64Encode(utf8.encode(secret.trim())),
      notes: _trimOrNull(notes),
      createdAt: existingCredential?.createdAt ?? now,
      updatedAt: now,
    );

    try {
      await _repository.save(record);
      _credentials = await _repository.getAll();
      _status = CredentialsStatus.loaded;
      _errorMessage = null;
      notifyListeners();
    } catch (error) {
      _status = CredentialsStatus.error;
      _errorMessage = error.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<String> revealSecret(String id) async {
    return _repository.revealSecret(id);
  }

  Future<void> deleteCredential(String id) async {
    try {
      await _repository.delete(id);
      _credentials = await _repository.getAll();
      _status = CredentialsStatus.loaded;
      _errorMessage = null;
      notifyListeners();
    } catch (error) {
      _status = CredentialsStatus.error;
      _errorMessage = error.toString();
      notifyListeners();
      rethrow;
    }
  }

  String? _trimOrNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }

    return trimmed;
  }
}
