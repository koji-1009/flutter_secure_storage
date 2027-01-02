import 'package:flutter_secure_storage_x/flutter_secure_storage_x.dart';
import 'package:flutter_secure_storage_x/test/test_flutter_secure_storage_platform.dart';
import 'package:flutter_secure_storage_x_platform_interface/flutter_secure_storage_x_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

class _RecordingPlatform extends TestFlutterSecureStoragePlatform {
  _RecordingPlatform() : super({});

  late StorageOptions lastOptions;

  @override
  Future<String?> read({required String key, required StorageOptions options}) {
    lastOptions = options;
    return super.read(key: key, options: options);
  }
}

void main() {
  test('setMockInitialValues', () async {
    FlutterSecureStorage.setMockInitialValues({'key': 'value'});
    const storage = FlutterSecureStorage();

    expect(await storage.read(key: 'key'), 'value');
    await storage.write(key: 'other', value: 'other value');
    expect(await storage.readAll(), {'key': 'value', 'other': 'other value'});
    await storage.write(key: 'other', value: null);
    expect(await storage.containsKey(key: 'other'), isFalse);
    await storage.deleteAll();
    expect(await storage.readAll(), isEmpty);
    expect(await storage.isCupertinoProtectedDataAvailable(), isNull);
  });

  group('options', () {
    const storage = FlutterSecureStorage(
      iOptions: IOSOptions(accountName: 'instance'),
      aOptions: AndroidOptions(resetOnError: true),
      lOptions: LinuxOptions(),
      wOptions: WindowsOptions(useBackwardCompatibility: true),
      webOptions: WebOptions(publicKey: 'instance'),
      mOptions: MacOsOptions(accountName: 'instance'),
    );
    late _RecordingPlatform platform;

    setUp(() {
      platform = _RecordingPlatform();
      FlutterSecureStoragePlatform.instance = platform;
    });

    test('the options of the instance are used by default', () async {
      await storage.read(key: 'key');

      final options = platform.lastOptions;
      expect(options.iOS, same(storage.iOptions));
      expect(options.android, same(storage.aOptions));
      expect(options.linux, same(storage.lOptions));
      expect(options.windows, same(storage.wOptions));
      expect(options.web, same(storage.webOptions));
      expect(options.macOS, same(storage.mOptions));
    });

    test('the options of the call take precedence', () async {
      const iOptions = IOSOptions(accountName: 'call');
      const aOptions = AndroidOptions();
      const wOptions = WindowsOptions();
      const webOptions = WebOptions(publicKey: 'call');
      const mOptions = MacOsOptions(accountName: 'call');

      await storage.read(
        key: 'key',
        iOptions: iOptions,
        aOptions: aOptions,
        wOptions: wOptions,
        webOptions: webOptions,
        mOptions: mOptions,
      );

      final options = platform.lastOptions;
      expect(options.iOS, same(iOptions));
      expect(options.android, same(aOptions));
      expect(options.windows, same(wOptions));
      expect(options.web, same(webOptions));
      expect(options.macOS, same(mOptions));
    });
  });
}
