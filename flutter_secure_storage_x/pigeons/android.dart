import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/android/messages.g.dart',
    kotlinOut: 'android/src/main/kotlin/com/koji_1009/app/fluttersecurestorage/Messages.g.kt',
    kotlinOptions: KotlinOptions(
      package: 'com.koji_1009.app.fluttersecurestorage',
    ),
    dartPackageName: 'flutter_secure_storage_x',
  ),
)
class AndroidOptionsMessage {
  AndroidOptionsMessage({required this.resetOnError});

  bool resetOnError;
}

@HostApi()
abstract class AndroidSecureStorageApi {
  @asyncCallback
  void write(String key, String value, AndroidOptionsMessage options);

  @asyncCallback
  String? read(String key, AndroidOptionsMessage options);

  @asyncCallback
  bool containsKey(String key, AndroidOptionsMessage options);

  @asyncCallback
  void delete(String key, AndroidOptionsMessage options);

  @asyncCallback
  Map<String, String> readAll(AndroidOptionsMessage options);

  @asyncCallback
  void deleteAll(AndroidOptionsMessage options);
}
