library;

import 'package:flutter_secure_storage_x_platform_interface/src/options/storage_options.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

export 'src/options/android_options.dart';
export 'src/options/apple_options.dart';
export 'src/options/ios_options.dart';
export 'src/options/linux_options.dart';
export 'src/options/macos_options.dart';
export 'src/options/storage_options.dart';
export 'src/options/web_options.dart';
export 'src/options/windows_options.dart';

/// The interface that implementations of flutter_secure_storage must implement.
///
/// Platform implementations should extend this class rather than implement it as `flutter_secure_storage`
/// does not consider newly added methods to be breaking changes. Extending this class
/// (using `extends`) ensures that the subclass will get the default implementation, while
/// platform implementations that `implements` this interface will be broken by newly added
/// [FlutterSecureStoragePlatform] methods.
abstract class FlutterSecureStoragePlatform extends PlatformInterface {
  FlutterSecureStoragePlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterSecureStoragePlatform? _instance;

  /// The implementation registered for the current platform.
  ///
  /// Throws a [StateError] if no implementation is registered.
  static FlutterSecureStoragePlatform get instance =>
      _instance ??
      (throw StateError(
        'No implementation of flutter_secure_storage_x is registered. '
        'In a background isolate, call '
        'DartPluginRegistrant.ensureInitialized() first. '
        'In tests, call FlutterSecureStorage.setMockInitialValues() first.',
      ));

  static set instance(FlutterSecureStoragePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<void> write({
    required String key,
    required String value,
    required StorageOptions options,
  });

  Future<String?> read({required String key, required StorageOptions options});

  Future<bool> containsKey({
    required String key,
    required StorageOptions options,
  });

  Future<void> delete({required String key, required StorageOptions options});

  Future<Map<String, String>> readAll({required StorageOptions options});

  Future<void> deleteAll({required StorageOptions options});

  /// Whether protected data is available.
  ///
  /// Returns null on platforms other than iOS and macOS.
  Future<bool?> isCupertinoProtectedDataAvailable() async => null;
}
