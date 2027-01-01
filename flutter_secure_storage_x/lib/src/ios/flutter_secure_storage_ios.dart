import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage_x/src/ios/messages.g.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';

/// iOS implementation of [FlutterSecureStoragePlatform].
class FlutterSecureStorageIOS extends FlutterSecureStoragePlatform {
  FlutterSecureStorageIOS({@visibleForTesting IOSSecureStorageApi? api})
    : _api = api ?? IOSSecureStorageApi();

  final IOSSecureStorageApi _api;

  /// Registers this plugin.
  static void registerWith() {
    FlutterSecureStoragePlatform.instance = FlutterSecureStorageIOS();
  }

  @override
  Future<void> write({
    required String key,
    required String value,
    required StorageOptions options,
  }) => _api.write(key, value, options.iOS.toMessage());

  @override
  Future<String?> read({
    required String key,
    required StorageOptions options,
  }) => _api.read(key, options.iOS.toMessage());

  @override
  Future<bool> containsKey({
    required String key,
    required StorageOptions options,
  }) => _api.containsKey(key, options.iOS.toMessage());

  @override
  Future<void> delete({required String key, required StorageOptions options}) =>
      _api.delete(key, options.iOS.toMessage());

  @override
  Future<Map<String, String>> readAll({required StorageOptions options}) =>
      _api.readAll(options.iOS.toMessage());

  @override
  Future<void> deleteAll({required StorageOptions options}) =>
      _api.deleteAll(options.iOS.toMessage());

  @override
  Future<bool?> isCupertinoProtectedDataAvailable() =>
      _api.isProtectedDataAvailable();
}

extension on IOSOptions {
  IOSOptionsMessage toMessage() => IOSOptionsMessage(
    groupId: groupId,
    accountName: accountName,
    accessibility: accessibility?.toMessage(),
    synchronizable: synchronizable,
  );
}

extension on KeychainAccessibility {
  KeychainAccessibilityMessage toMessage() => switch (this) {
    KeychainAccessibility.passcode => KeychainAccessibilityMessage.passcode,
    KeychainAccessibility.unlocked => KeychainAccessibilityMessage.unlocked,
    KeychainAccessibility.unlocked_this_device =>
      KeychainAccessibilityMessage.unlockedThisDevice,
    KeychainAccessibility.first_unlock =>
      KeychainAccessibilityMessage.firstUnlock,
    KeychainAccessibility.first_unlock_this_device =>
      KeychainAccessibilityMessage.firstUnlockThisDevice,
  };
}
