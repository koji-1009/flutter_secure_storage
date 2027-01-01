import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage_x_linux/src/messages.g.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';

/// Linux implementation of [FlutterSecureStoragePlatform].
class FlutterSecureStorageLinux extends FlutterSecureStoragePlatform {
  FlutterSecureStorageLinux({@visibleForTesting SecureStorageApi? api})
    : _api = api ?? SecureStorageApi();

  final SecureStorageApi _api;

  /// Registers this plugin.
  static void registerWith() {
    FlutterSecureStoragePlatform.instance = FlutterSecureStorageLinux();
  }

  @override
  Future<void> write({
    required String key,
    required String value,
    required StorageOptions options,
  }) => _api.write(key, value);

  @override
  Future<String?> read({
    required String key,
    required StorageOptions options,
  }) => _api.read(key);

  @override
  Future<bool> containsKey({
    required String key,
    required StorageOptions options,
  }) => _api.containsKey(key);

  @override
  Future<void> delete({required String key, required StorageOptions options}) =>
      _api.deleteKey(key);

  @override
  Future<Map<String, String>> readAll({required StorageOptions options}) =>
      _api.readAll();

  @override
  Future<void> deleteAll({required StorageOptions options}) => _api.deleteAll();
}
