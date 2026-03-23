import 'package:localcredential/model/credential.dart';

abstract class CredentialRepository {
  Future<List<CredentialRecord>> getAll();
  Future<void> save(CredentialRecord record);
  Future<void> delete(String id);
  Future<String> revealSecret(String id);
}
