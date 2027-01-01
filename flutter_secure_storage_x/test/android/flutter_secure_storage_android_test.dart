import 'package:flutter/services.dart';
import 'package:flutter_secure_storage_x/src/android/flutter_secure_storage_android.dart';
import 'package:flutter_secure_storage_x/src/android/messages.g.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const options = StorageOptions(android: AndroidOptions(resetOnError: true));
  final message = AndroidOptionsMessage(resetOnError: true);
  final storage = FlutterSecureStorageAndroid();
  final calls = <(String, Object?)>[];

  void mock(String method, List<Object?> reply) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockDecodedMessageHandler<Object?>(
          BasicMessageChannel(
            'dev.flutter.pigeon.flutter_secure_storage_x.AndroidSecureStorageApi.$method',
            AndroidSecureStorageApi.pigeonChannelCodec,
          ),
          (arguments) async {
            calls.add((method, arguments));
            return reply;
          },
        );
  }

  setUp(calls.clear);

  test('registerWith', () {
    FlutterSecureStorageAndroid.registerWith();
    expect(
      FlutterSecureStoragePlatform.instance,
      isA<FlutterSecureStorageAndroid>(),
    );
  });

  test('write', () async {
    mock('write', [null]);
    await storage.write(key: 'key', value: 'value', options: options);
    expect(calls.single.$1, 'write');
    expect(calls.single.$2, ['key', 'value', message]);
  });

  test('read', () async {
    mock('read', ['value']);
    expect(await storage.read(key: 'key', options: options), 'value');
    expect(calls.single.$2, ['key', message]);
  });

  test('read returns null when there is no value', () async {
    mock('read', [null]);
    expect(await storage.read(key: 'key', options: options), isNull);
  });

  test('containsKey', () async {
    mock('containsKey', [true]);
    expect(await storage.containsKey(key: 'key', options: options), isTrue);
    expect(calls.single.$2, ['key', message]);
  });

  test('delete', () async {
    mock('delete', [null]);
    await storage.delete(key: 'key', options: options);
    expect(calls.single.$2, ['key', message]);
  });

  test('readAll', () async {
    mock('readAll', [
      {'key': 'value'},
    ]);
    expect(await storage.readAll(options: options), {'key': 'value'});
    expect(calls.single.$2, [message]);
  });

  test('deleteAll', () async {
    mock('deleteAll', [null]);
    await storage.deleteAll(options: options);
    expect(calls.single.$2, [message]);
  });

  test('errors are thrown as PlatformException', () async {
    mock('read', ['Cipher Error', 'message', 'details']);
    await expectLater(
      storage.read(key: 'key', options: options),
      throwsA(
        isA<PlatformException>()
            .having((e) => e.code, 'code', 'Cipher Error')
            .having((e) => e.message, 'message', 'message')
            .having((e) => e.details, 'details', 'details'),
      ),
    );
  });

  test('isCupertinoProtectedDataAvailable is null', () async {
    expect(await storage.isCupertinoProtectedDataAvailable(), isNull);
  });
}
