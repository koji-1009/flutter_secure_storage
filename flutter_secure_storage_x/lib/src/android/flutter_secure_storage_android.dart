import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage_x/src/android/messages.g.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';

/// Android implementation of [FlutterSecureStoragePlatform].
class FlutterSecureStorageAndroid extends FlutterSecureStoragePlatform {
  FlutterSecureStorageAndroid({@visibleForTesting AndroidSecureStorageApi? api})
    : _api = api ?? AndroidSecureStorageApi();

  final AndroidSecureStorageApi _api;

  /// Registers this plugin.
  static void registerWith() {
    FlutterSecureStoragePlatform.instance = FlutterSecureStorageAndroid();
  }

  @override
  Future<void> write({
    required String key,
    required String value,
    required StorageOptions options,
  }) => _api.write(key, value, options.android.toMessage());

  @override
  Future<String?> read({
    required String key,
    required StorageOptions options,
  }) => _api.read(key, options.android.toMessage());

  @override
  Future<bool> containsKey({
    required String key,
    required StorageOptions options,
  }) => _api.containsKey(key, options.android.toMessage());

  @override
  Future<void> delete({required String key, required StorageOptions options}) =>
      _api.delete(key, options.android.toMessage());

  @override
  Future<Map<String, String>> readAll({required StorageOptions options}) =>
      _api.readAll(options.android.toMessage());

  @override
  Future<void> deleteAll({required StorageOptions options}) =>
      _api.deleteAll(options.android.toMessage());
}

extension on AndroidOptions {
  AndroidOptionsMessage toMessage() =>
      AndroidOptionsMessage(resetOnError: resetOnError);
}
