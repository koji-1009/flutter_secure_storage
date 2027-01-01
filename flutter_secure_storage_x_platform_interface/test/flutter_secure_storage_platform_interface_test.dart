import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

import 'flutter_secure_storage_platform_interface_mock.dart';

void main() {
  group('flutter_secure_storage_platform', () {
    // Must run first: the instance cannot be unset.
    test('Throws when no implementation is registered', () {
      expect(() => FlutterSecureStoragePlatform.instance, throwsStateError);
    });

    test('Cannot be implemented with `implements`', () {
      expect(() {
        FlutterSecureStoragePlatform.instance =
            ImplementsFlutterSecureStoragePlatform();
      }, throwsA(isInstanceOf<AssertionError>()));
    });

    test('Can be mocked with `implements`', () {
      final mock = MockFlutterSecureStoragePlatform();
      FlutterSecureStoragePlatform.instance = mock;
      expect(FlutterSecureStoragePlatform.instance, same(mock));
    });

    test('Can be extended', () {
      final extended = ExtendsFlutterSecureStoragePlatform();
      FlutterSecureStoragePlatform.instance = extended;
      expect(FlutterSecureStoragePlatform.instance, same(extended));
    });

    test('isCupertinoProtectedDataAvailable is null by default', () async {
      expect(
        await ExtendsFlutterSecureStoragePlatform()
            .isCupertinoProtectedDataAvailable(),
        isNull,
      );
    });
  });

  group('options', () {
    test('StorageOptions uses the default options of every platform', () {
      const options = StorageOptions();

      expect(options.android.resetOnError, isFalse);
      expect(options.iOS.groupId, isNull);
      expect(options.iOS.accountName, AppleOptions.defaultAccountName);
      expect(options.iOS.accessibility, KeychainAccessibility.unlocked);
      expect(options.iOS.synchronizable, isFalse);
      expect(options.macOS.groupId, isNull);
      expect(options.macOS.accountName, AppleOptions.defaultAccountName);
      expect(options.macOS.accessibility, KeychainAccessibility.unlocked);
      expect(options.macOS.synchronizable, isFalse);
      expect(options.macOS.useDataProtectionKeyChain, isTrue);
      expect(options.web.dbName, 'FlutterEncryptedStorage');
      expect(options.web.publicKey, 'FlutterSecureStorage');
      expect(options.web.wrapKey, isEmpty);
      expect(options.web.wrapKeyIv, isEmpty);
      expect(options.windows.useBackwardCompatibility, isFalse);
    });

    test('copyWith replaces only the given values', () {
      const iOS = IOSOptions(
        groupId: 'group',
        accountName: 'account',
        accessibility: KeychainAccessibility.passcode,
        synchronizable: true,
      );
      final copiedIOS = iOS.copyWith(accountName: 'other');
      expect(copiedIOS.groupId, 'group');
      expect(copiedIOS.accountName, 'other');
      expect(copiedIOS.accessibility, KeychainAccessibility.passcode);
      expect(copiedIOS.synchronizable, isTrue);

      const macOS = MacOsOptions(
        groupId: 'group',
        accessibility: KeychainAccessibility.first_unlock,
        useDataProtectionKeyChain: false,
      );
      final copiedMacOS = macOS.copyWith(synchronizable: true);
      expect(copiedMacOS.groupId, 'group');
      expect(copiedMacOS.accessibility, KeychainAccessibility.first_unlock);
      expect(copiedMacOS.synchronizable, isTrue);
      expect(copiedMacOS.useDataProtectionKeyChain, isFalse);

      expect(
        const AndroidOptions(resetOnError: true).copyWith().resetOnError,
        isTrue,
      );
      expect(
        const WindowsOptions()
            .copyWith(useBackwardCompatibility: true)
            .useBackwardCompatibility,
        isTrue,
      );
    });
  });
}
