import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage_x_macos/src/messages.g.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';

/// macOS implementation of [FlutterSecureStoragePlatform].
class FlutterSecureStorageMacOS extends FlutterSecureStoragePlatform {
  FlutterSecureStorageMacOS({@visibleForTesting MacOsSecureStorageApi? api})
    : _api = api ?? MacOsSecureStorageApi();

  final MacOsSecureStorageApi _api;

  /// Registers this plugin.
  static void registerWith() {
    FlutterSecureStoragePlatform.instance = FlutterSecureStorageMacOS();
  }

  @override
  Future<void> write({
    required String key,
    required String value,
    required StorageOptions options,
  }) => _api.write(key, value, options.macOS.toMessage());

  @override
  Future<String?> read({
    required String key,
    required StorageOptions options,
  }) => _api.read(key, options.macOS.toMessage());

  @override
  Future<bool> containsKey({
    required String key,
    required StorageOptions options,
  }) => _api.containsKey(key, options.macOS.toMessage());

  @override
  Future<void> delete({required String key, required StorageOptions options}) =>
      _api.delete(key, options.macOS.toMessage());

  @override
  Future<Map<String, String>> readAll({required StorageOptions options}) =>
      _api.readAll(options.macOS.toMessage());

  @override
  Future<void> deleteAll({required StorageOptions options}) =>
      _api.deleteAll(options.macOS.toMessage());

  @override
  Future<bool?> isCupertinoProtectedDataAvailable() =>
      _api.isProtectedDataAvailable();
}

extension on MacOsOptions {
  MacOsOptionsMessage toMessage() => MacOsOptionsMessage(
    groupId: groupId,
    accountName: accountName,
    accessibility: accessibility?.toMessage(),
    synchronizable: synchronizable,
    useDataProtectionKeyChain: useDataProtectionKeyChain,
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
