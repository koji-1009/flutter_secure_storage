import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/messages.g.dart',
    gobjectHeaderOut: 'linux/messages.g.h',
    gobjectSourceOut: 'linux/messages.g.cc',
    gobjectOptions: GObjectOptions(module: 'FlutterSecureStorageXLinux'),
    dartPackageName: 'flutter_secure_storage_x_linux',
  ),
)
@HostApi()
abstract class SecureStorageApi {
  void write(String key, String value);

  String? read(String key);

  bool containsKey(String key);

  // Not `delete`: the GObject generator uses the method name as a field name,
  // and `delete` is a reserved word in C++.
  void deleteKey(String key);

  Map<String, String> readAll();

  void deleteAll();
}
