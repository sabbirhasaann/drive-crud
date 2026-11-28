abstract class CredentialService {
  Future<void> saveCredential(String credential);
  Future<void> clearCredential();
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
}
