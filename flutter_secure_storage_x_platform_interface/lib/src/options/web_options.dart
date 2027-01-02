/// Specific options for web platform.
class WebOptions {
  const WebOptions({
    this.dbName = 'FlutterEncryptedStorage',
    this.publicKey = 'FlutterSecureStorage',
    this.wrapKey = '',
    this.wrapKeyIv = '',
  });

  static const WebOptions defaultOptions = WebOptions();

  final String dbName;
  final String publicKey;
  final String wrapKey;
  final String wrapKeyIv;
}
