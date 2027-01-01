import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';
import 'package:mockito/mockito.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterSecureStoragePlatform extends Mock
    with MockPlatformInterfaceMixin
    implements FlutterSecureStoragePlatform {}

class ImplementsFlutterSecureStoragePlatform extends Mock
    implements FlutterSecureStoragePlatform {}

class ExtendsFlutterSecureStoragePlatform extends FlutterSecureStoragePlatform {
  @override
  Future<bool> containsKey({
    required String key,
    required StorageOptions options,
  }) => Future.value(true);

  @override
  Future<void> delete({required String key, required StorageOptions options}) =>
      Future<void>.value();

  @override
  Future<void> deleteAll({required StorageOptions options}) =>
      Future<void>.value();

  @override
  Future<String?> read({
    required String key,
    required StorageOptions options,
  }) => Future<String?>.value();

  @override
  Future<Map<String, String>> readAll({required StorageOptions options}) =>
      Future.value(<String, String>{});

  @override
  Future<void> write({
    required String key,
    required String value,
    required StorageOptions options,
  }) => Future<void>.value();
}
