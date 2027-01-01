import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/messages.g.dart',
    swiftOut: 'macos/flutter_secure_storage_x_macos/Sources/flutter_secure_storage_x_macos/Messages.g.swift',
    dartPackageName: 'flutter_secure_storage_x_macos',
  ),
)
enum KeychainAccessibilityMessage {
  passcode,
  unlocked,
  unlockedThisDevice,
  firstUnlock,
  firstUnlockThisDevice,
}

class MacOsOptionsMessage {
  MacOsOptionsMessage({
    required this.groupId,
    required this.accountName,
    required this.accessibility,
    required this.synchronizable,
    required this.useDataProtectionKeyChain,
  });

  String? groupId;
  String? accountName;
  KeychainAccessibilityMessage? accessibility;
  bool synchronizable;
  bool useDataProtectionKeyChain;
}

@HostApi()
abstract class MacOsSecureStorageApi {
  @asyncCallback
  void write(String key, String value, MacOsOptionsMessage options);

  @asyncCallback
  String? read(String key, MacOsOptionsMessage options);

  @asyncCallback
  bool containsKey(String key, MacOsOptionsMessage options);

  @asyncCallback
  void delete(String key, MacOsOptionsMessage options);

  @asyncCallback
  Map<String, String> readAll(MacOsOptionsMessage options);

  @asyncCallback
  void deleteAll(MacOsOptionsMessage options);

  bool isProtectedDataAvailable();
}
