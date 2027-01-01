import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';
import 'package:flutter_secure_storage_x_windows/src/messages.g.dart';

/// The storage used by versions before the migration to FFI.
///
/// Only used for backward compatibility.
class LegacyFlutterSecureStorageWindows extends FlutterSecureStoragePlatform {
  LegacyFlutterSecureStorageWindows({
    @visibleForTesting LegacySecureStorageApi? api,
  }) : _api = api ?? LegacySecureStorageApi();

  final LegacySecureStorageApi _api;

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
      _api.delete(key);

  @override
  Future<Map<String, String>> readAll({required StorageOptions options}) =>
      _api.readAll();

  @override
  Future<void> deleteAll({required StorageOptions options}) => _api.deleteAll();
}
