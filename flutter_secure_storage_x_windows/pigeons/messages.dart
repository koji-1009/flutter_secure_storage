import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/messages.g.dart',
    cppHeaderOut: 'windows/messages.g.h',
    cppSourceOut: 'windows/messages.g.cpp',
    cppOptions: CppOptions(namespace: 'flutter_secure_storage_x_windows'),
    dartPackageName: 'flutter_secure_storage_x_windows',
  ),
)
/// Access to the storage used by versions before the migration to FFI.
///
/// Only used for backward compatibility.
@HostApi()
abstract class LegacySecureStorageApi {
  void write(String key, String value);

  String? read(String key);

  bool containsKey(String key);

  void delete(String key);

  Map<String, String> readAll();

  void deleteAll();
}
