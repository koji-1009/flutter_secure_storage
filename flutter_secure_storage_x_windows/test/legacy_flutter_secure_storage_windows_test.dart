import 'package:flutter/services.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';
import 'package:flutter_secure_storage_x_windows/src/legacy_flutter_secure_storage_windows.dart';
import 'package:flutter_secure_storage_x_windows/src/messages.g.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const options = StorageOptions();
  final storage = LegacyFlutterSecureStorageWindows();
  final calls = <(String, Object?)>[];

  void mock(String method, List<Object?> reply) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockDecodedMessageHandler<Object?>(
          BasicMessageChannel(
            'dev.flutter.pigeon.flutter_secure_storage_x_windows.LegacySecureStorageApi.$method',
            LegacySecureStorageApi.pigeonChannelCodec,
          ),
          (arguments) async {
            calls.add((method, arguments));
            return reply;
          },
        );
  }

  setUp(calls.clear);

  test('write', () async {
    mock('write', [null]);
    await storage.write(key: 'key', value: 'value', options: options);
    expect(calls.single.$2, ['key', 'value']);
  });

  test('read', () async {
    mock('read', ['value']);
    expect(await storage.read(key: 'key', options: options), 'value');
    expect(calls.single.$2, ['key']);
  });

  test('containsKey', () async {
    mock('containsKey', [true]);
    expect(await storage.containsKey(key: 'key', options: options), isTrue);
    expect(calls.single.$2, ['key']);
  });

  test('delete', () async {
    mock('delete', [null]);
    await storage.delete(key: 'key', options: options);
    expect(calls.single.$2, ['key']);
  });

  test('readAll', () async {
    mock('readAll', [
      {'key': 'value'},
    ]);
    expect(await storage.readAll(options: options), {'key': 'value'});
    expect(calls, hasLength(1));
  });

  test('deleteAll', () async {
    mock('deleteAll', [null]);
    await storage.deleteAll(options: options);
    expect(calls, hasLength(1));
  });
}
