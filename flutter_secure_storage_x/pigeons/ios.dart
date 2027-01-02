import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/ios/messages.g.dart',
    swiftOut: 'ios/flutter_secure_storage_x/Sources/flutter_secure_storage_x/Messages.g.swift',
    dartPackageName: 'flutter_secure_storage_x',
  ),
)
enum KeychainAccessibilityMessage {
  passcode,
  unlocked,
  unlockedThisDevice,
  firstUnlock,
  firstUnlockThisDevice,
}

class IOSOptionsMessage {
  IOSOptionsMessage({
    required this.groupId,
    required this.accountName,
    required this.accessibility,
    required this.synchronizable,
  });

  String? groupId;
  String? accountName;
  KeychainAccessibilityMessage? accessibility;
  bool synchronizable;
}

@HostApi()
abstract class IOSSecureStorageApi {
  @asyncCallback
  void write(String key, String value, IOSOptionsMessage options);

  @asyncCallback
  String? read(String key, IOSOptionsMessage options);

  @asyncCallback
  bool containsKey(String key, IOSOptionsMessage options);

  @asyncCallback
  void delete(String key, IOSOptionsMessage options);

  @asyncCallback
  Map<String, String> readAll(IOSOptionsMessage options);

  @asyncCallback
  void deleteAll(IOSOptionsMessage options);

  bool isProtectedDataAvailable();
}
