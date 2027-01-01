import 'package:flutter/services.dart';
import 'package:flutter_secure_storage_x_macos/flutter_secure_storage_x_macos.dart';
import 'package:flutter_secure_storage_x_macos/src/messages.g.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const options = StorageOptions(
    macOS: MacOsOptions(
      groupId: 'group',
      accountName: 'account',
      accessibility: KeychainAccessibility.first_unlock,
      synchronizable: true,
      useDataProtectionKeyChain: false,
    ),
  );
  final message = MacOsOptionsMessage(
    groupId: 'group',
    accountName: 'account',
    accessibility: KeychainAccessibilityMessage.firstUnlock,
    synchronizable: true,
    useDataProtectionKeyChain: false,
  );
  final storage = FlutterSecureStorageMacOS();
  final calls = <(String, Object?)>[];

  void mock(String method, List<Object?> reply) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockDecodedMessageHandler<Object?>(
          BasicMessageChannel(
            'dev.flutter.pigeon.flutter_secure_storage_x_macos.MacOsSecureStorageApi.$method',
            MacOsSecureStorageApi.pigeonChannelCodec,
          ),
          (arguments) async {
            calls.add((method, arguments));
            return reply;
          },
        );
  }

  setUp(calls.clear);

  test('registerWith', () {
    FlutterSecureStorageMacOS.registerWith();
    expect(
      FlutterSecureStoragePlatform.instance,
      isA<FlutterSecureStorageMacOS>(),
    );
  });

  test('write', () async {
    mock('write', [null]);
    await storage.write(key: 'key', value: 'value', options: options);
    expect(calls.single.$2, ['key', 'value', message]);
  });

  test('read', () async {
    mock('read', ['value']);
    expect(await storage.read(key: 'key', options: options), 'value');
    expect(calls.single.$2, ['key', message]);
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

  test('isCupertinoProtectedDataAvailable', () async {
    mock('isProtectedDataAvailable', [false]);
    expect(await storage.isCupertinoProtectedDataAvailable(), isFalse);
  });

  const accessibilities = {
    null: null,
    KeychainAccessibility.passcode: KeychainAccessibilityMessage.passcode,
    KeychainAccessibility.unlocked: KeychainAccessibilityMessage.unlocked,
    KeychainAccessibility.unlocked_this_device:
        KeychainAccessibilityMessage.unlockedThisDevice,
    KeychainAccessibility.first_unlock:
        KeychainAccessibilityMessage.firstUnlock,
    KeychainAccessibility.first_unlock_this_device:
        KeychainAccessibilityMessage.firstUnlockThisDevice,
  };
  for (final MapEntry(key: accessibility, value: expected)
      in accessibilities.entries) {
    test('accessibility: $accessibility', () async {
      mock('deleteAll', [null]);
      await storage.deleteAll(
        options: StorageOptions(
          macOS: MacOsOptions(accessibility: accessibility),
        ),
      );
      expect(calls.single.$2, [
        MacOsOptionsMessage(
          accountName: AppleOptions.defaultAccountName,
          accessibility: expected,
          synchronizable: false,
          useDataProtectionKeyChain: true,
        ),
      ]);
    });
  }
}
