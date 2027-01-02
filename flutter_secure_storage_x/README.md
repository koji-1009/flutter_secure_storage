# flutter_secure_storage_x

[![pub package](https://img.shields.io/pub/v/flutter_secure_storage_x.svg)](https://pub.dev/packages/flutter_secure_storage_x)
[![Analyze](https://github.com/koji-1009/flutter_secure_storage/actions/workflows/analyze.yml/badge.svg)](https://github.com/koji-1009/flutter_secure_storage/actions/workflows/analyze.yml)
[![Integration Test](https://github.com/koji-1009/flutter_secure_storage/actions/workflows/integration_test.yml/badge.svg)](https://github.com/koji-1009/flutter_secure_storage/actions/workflows/integration_test.yml)

This package is a fork of the popular [flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage) package.

## Philosophy

`flutter_secure_storage_x` is designed with a focus on long-term stability and maintainability for the most common use cases.

Rather than offering an exhaustive feature set, we aim to provide a minimal, transparent layer that respects and utilizes the native security primitives provided by the OS (such as **Android KeyStore**, **Jetpack DataStore**, and **Apple Keychain**).

### Note on Specialized Requirements

Specialized features, such as biometric authentication, require holistic design—from checking prerequisites and handling failure recovery to balancing user experience (UX) with strict security requirements.

For these specialized use cases or applications requiring extreme security levels, we recommend that developers implement their own native code. This ensures the implementation is fully optimized and tailored to the specific needs of the application, rather than relying on generalized library options.

For more detailed information and usage examples, please refer to the example app.

## Roadmap & History

### Android

The following table outlines the evolution of storage and encryption on Android, and the recommended migration path.

| Version           | Storage Backend                                         | Encryption                                                | Migration Status                                                                                                                                                                                                           |
|:----------------- |:------------------------------------------------------- |:--------------------------------------------------------- |:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **v10**           | _SharedPreferences_ (Default) <br> DataStore (Opt-in)   | Custom Implementation <br> & _EncryptedSharedPreferences_ | **Migration Bridge.** Essential for v9 users. Ensures data accessibility before _EncryptedSharedPreferences_ removal in v11.                                                                                               |
| **v11**           | _SharedPreferences_ (Default) <br> DataStore (Opt-in)   | Custom Implementation <br> (RSA/AES)                      | **Stabilization.** Removed unstable EncryptedSharedPreferences.                                                                                                                                                            |
| **v12**           | _SharedPreferences_ (Default) <br> DataStore (Opt-in)   | **Android KeyStore** <br> (OS Standard)                   | **MANDATORY MIGRATION BRIDGE.** <br> **IMPORTANT:** This is the **LAST** version that supports migrating data from Custom Implementation. Users MUST upgrade to v12 and launch the app to migrate data to KeyStore format. |
| **v13**           | **DataStore (Default)** <br> SharedPreferences (Legacy)  | **Android KeyStore ONLY**                                 | **BREAKING CHANGE.** <br> Support for Custom Implementation logic is **REMOVED**. Any data not already migrated to KeyStore (via v12) will be **LOST/UNREADABLE**. <br> Default backend switches to DataStore.             |
| **v14**           | **DataStore ONLY**                                      | **Android KeyStore**                                      | **MANDATORY MIGRATION BRIDGE.** <br> SharedPreferences support is completely removed. <br> **IMPORTANT:** This is the **LAST** version that migrates keys stored with `preferencesKeyPrefix` to unprefixed keys. Users MUST upgrade to v14 and launch the app before upgrading to v15 or later. |
| **v15**           | **DataStore ONLY**                                      | **Android KeyStore**                                      | **Finalization.** `preferencesKeyPrefix` and its migration logic are removed. Any data not already migrated (via v14) will be **LOST/UNREADABLE**.                                                                        |
| **v16** (Current) | **DataStore ONLY**                                      | **Android KeyStore**                                      | No change to the stored data. See [Migrating from v15 to v16](#migrating-from-v15-to-v16) for the API changes.                                                                                                             |

> [!IMPORTANT]
> **Android Migration Warning (v12 -> v13)**
>
> **In v13, the decryption logic for "Custom Implementation (RSA/AES)" used in v11 and earlier will be completely removed.**
> v13 can only read data encrypted with "Android KeyStore".
>
> Therefore, **if you update directly from v11 to v13 without going through v12, all existing encrypted data will become unreadable and lost.**
>
> Developers must follow these steps:
>
> 1. Update the app to **v12** and release it.
> 2. Ensure users launch the v12 app to complete the internal data migration to KeyStore (migration happens automatically on first launch in v12).
> 3. After a sufficient migration period, update to **v13** (DataStore default).

> [!IMPORTANT]
> **Android Migration Warning (v14 -> v15)**
>
> **In v14, keys are no longer stored with `preferencesKeyPrefix`.** Existing keys stored with the prefix are automatically migrated to unprefixed keys on first launch. This applies whether you use the default prefix or a custom one.
> In v15, `preferencesKeyPrefix` and this migration logic have been removed.
>
> Therefore, **if you update directly from v13 or earlier to v15 or later without going through v14, all existing data will become unreadable and lost.**
>
> Developers must follow these steps:
>
> 1. Update the app to **v14** and release it. If you use a custom `preferencesKeyPrefix`, keep passing the same value.
> 2. Ensure users launch the v14 app to complete the internal key migration (migration happens automatically on first launch in v14).
> 3. After a sufficient migration period, update to **v15 or later**.

### Summary

* **v10 & v11**: Focus on stability and preparing for **DataStore**.
* **v12**: Unifies encryption to the standard **Android KeyStore**. All legacy custom implementations (RSA/AES) are removed to improve security and maintainability.
* **v13**: **DataStore** becomes the default backend. Support for Custom Implementation logic is completely removed.
* **v14**: **DataStore** becomes the only supported backend. **SharedPreferences** support is removed. Keys stored with `preferencesKeyPrefix` are migrated to unprefixed keys.
* **v15**: `preferencesKeyPrefix` and its migration logic are removed.
* **v16 (Current)**: The platform communication is type-safe with [pigeon](https://pub.dev/packages/pigeon). The stored data does not change.

> **Note**: Direct upgrades from v12 or earlier to v14 or later are not supported. Users must go through v12, v13 and v14 in order. v13 migrates data from SharedPreferences to DataStore, and v14 migrates prefixed keys to unprefixed keys. v15 has no migration logic, so once the v14 migration is complete, users can upgrade directly to v15 or any later version.

### iOS

* **v15**: `onCupertinoProtectedDataAvailabilityChanged`, deprecated in v14, is removed. If you need to observe protected data availability, implement it in your app with native code. `isCupertinoProtectedDataAvailable` is still available.

### Windows & Linux

**Planned for v16+**.
v15 completes the Android storage changes (v12-v15). Major updates for Windows and Linux will be addressed in v16 or later.

* **Windows**: [Issue #87](https://github.com/koji-1009/flutter_secure_storage/issues/87)
* **Linux**: [Issue #88](https://github.com/koji-1009/flutter_secure_storage/issues/88)

## Migrating from v15 to v16

v16 replaces the hand-written `MethodChannel` with type-safe bindings generated by [pigeon](https://pub.dev/packages/pigeon). The methods and options of `FlutterSecureStorage` are the same, and the stored data does not change, so most apps only need to update the version.

You need to change your code in the following cases.

* **Your tests mock the `plugins.koji-1009.com/flutter_secure_storage` channel.** The channel is removed. Use `FlutterSecureStorage.setMockInitialValues({})` instead.
* **You use the storage in an isolate that you spawn** (`Isolate.spawn`, `Isolate.run` or `compute`). Call `DartPluginRegistrant.ensureInitialized()` in the isolate, in addition to `BackgroundIsolateBinaryMessenger.ensureInitialized(token)`. Otherwise a `StateError` is thrown.
* **You use `params` or `toMap()` of the option classes, or the `Options` class.** They are removed. The values are available as properties, such as `IOSOptions.accountName`.
* **You use `FlutterSecureStorage.kUnsupportedPlatform`.** It is removed. A `StateError` is thrown on unsupported platforms.
* **You handle the `code` of `PlatformException`.** `Missing Parameter`, `Invalid Parameter`, `Bad arguments` and `Plugin Not Initialized` are removed. On Android, malformed stored data is now reported as `Exception Encountered` instead of `Missing Parameter`. With `AndroidOptions(resetOnError: true)`, all stored data is deleted in this case and no exception is thrown.
* **You call `isCupertinoProtectedDataAvailable` while other operations are running (iOS and macOS).** It now returns immediately instead of waiting for them. Await the other operations first if you depend on the order.
* **You extend or implement `FlutterSecureStoragePlatform`.** The `options` parameter is now a `StorageOptions` instead of a `Map<String, String>`, and `MethodChannelFlutterSecureStorage` is removed.

## Platform Implementation

Please note that this table represents the functions implemented in this repository and it is possible that changes haven't yet been released on pub.dev

|         | read               | write              | delete             | containsKey        | readAll            | deleteAll          | isCupertinoProtectedDataAvailable |
| ------- | ------------------ | ------------------ | ------------------ | ------------------ | ------------------ | ------------------ | --------------------------------- |
| Android | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: |                                   |
| iOS     | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark:                |
| Windows | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: |                                   |
| Linux   | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: |                                   |
| macOS   | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark:                |
| Web     | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: | :white_check_mark: |                                   |

## Getting Started

If not already present, call `WidgetsFlutterBinding.ensureInitialized()` in your `main()` function before using the storage. See this issue for more information: [https://github.com/mogol/flutter_secure_storage/issues/336](https://github.com/mogol/flutter_secure_storage/issues/336)

```dart
import 'package:flutter_secure_storage_x/flutter_secure_storage_x.dart';

// Create storage
final storage = FlutterSecureStorage();

// Read value
String? value = await storage.read(key: key);

// Read all values
Map<String, String> allValues = await storage.readAll();

// Delete value
await storage.delete(key: key);

// Delete all
await storage.deleteAll();

// Write value
await storage.write(key: key, value: value);
```

## Important Considerations

### Background Access

By default, this package configures the iOS Keychain to only allow data access when the device is unlocked. This is a security feature to protect sensitive data.

This means that on iOS, if your app is launched in the background (e.g., by a push notification or background fetch) while the device is locked, any attempts to access the secure storage will fail.

If your application requires background access to the storage, you must configure this explicitly. This allows fetching secure values while the app is backgrounded by specifying `first_unlock` or `first_unlock_this_device`. The default, if not specified, is `unlocked`.

**iOS:**
Use the `iOptions` parameter with an appropriate `KeychainAccessibility` value, such as `KeychainAccessibility.first_unlock_this_device`.

An example using `KeychainAccessibility.first_unlock`:

```dart
final options = IOSOptions(
  accessibility: KeychainAccessibility.first_unlock,
);
await storage.write(
  key: key,
  value: value,
  iOptions: options,
);
```

**Android:**
The default Android settings generally allow background access as long as the device has been unlocked once since booting. No special configuration is typically needed for this use case.

## Platform-specific configuration

### Android

In `[project]/android/app/build.gradle.kts` set `minSdk` to >= 24.

```kotlin
android {
    // ...

    defaultConfig {
        // ...
        minSdk = 24
        // ...
    }
}
```

#### Excluding data from Auto Backup and device transfer

By default, Android backs up app data via Auto Backup (Google Drive) and allows it to be carried over via device-to-device transfer.

Encryption keys used by `flutter_secure_storage_x` are managed by **Android KeyStore**, which binds them to the device hardware. **KeyStore keys cannot be restored to another device**, so any encrypted values that get restored from a backup or transfer will become unreadable.

To prevent this, exclude the DataStore directory from backup and transfer.

Create `android/app/src/main/res/xml/data_extraction_rules.xml`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<!-- https://developer.android.com/identity/data/autobackup#xml-syntax-android-12 -->
<data-extraction-rules>
    <cloud-backup>
        <exclude
            domain="file"
            path="datastore/" />
    </cloud-backup>
    <device-transfer>
        <exclude
            domain="file"
            path="datastore/" />
    </device-transfer>
    <cross-platform-transfer platform="ios">
        <exclude
            domain="file"
            path="datastore/" />
    </cross-platform-transfer>
</data-extraction-rules>
```

Then reference it from `android/app/src/main/AndroidManifest.xml`:

```xml
<application
    ...
    android:dataExtractionRules="@xml/data_extraction_rules">
```

The example above excludes the whole `datastore/` directory, which is convenient if you only use DataStore through this package. If you also rely on other libraries that share the same directory — for example, recent versions of the `shared_preferences` Flutter plugin, which use DataStore as the Android backend — and you want their data to remain backed up, target the file used by this package instead:

```xml
<exclude
    domain="file"
    path="datastore/FlutterSecureStorageX.preferences_pb" />
```

> **Note**: `android:dataExtractionRules` is honored on Android 12 (API 31) and above. To cover backups on Android 11 and below, also configure [`android:fullBackupContent`](https://developer.android.com/guide/topics/data/autobackup#IncludingFiles).

### Web

The web implementation uses WebCrypto and should be considered experimental. It only works on secure contexts (HTTPS or localhost). Feedback is welcome to help improve it.

The intent is for the browser to create the private key, and as a result, the encrypted strings in `localStorage` are not portable to other browsers or other machines and will only work on the same domain.

**It is VERY important that you have HTTP Strict Transport Security enabled and the proper headers applied to your responses, or you could be subject to a JavaScript hijacking attack.**

Please see:

* [https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Strict-Transport-Security](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Strict-Transport-Security)
* [https://www.netsparker.com/blog/web-security/http-security-headers/](https://www.netsparker.com/blog/web-security/http-security-headers/)

#### WASM support

Supported from v2.0.0.

#### application-specific key option

On the web, all keys are stored in `localStorage`. This package offers an option to wrap these stored keys with an application-specific key to make analysis more difficult.

```dart
final _storage = const FlutterSecureStorage(
  webOptions: WebOptions(
    wrapKey: '${your_application_specific_key}',
    wrapKeyIv: '${your_application_specific_iv}',
  ),
);
```

This option encrypts the key stored in `localStorage` with [WebCrypto wrapKey](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/wrapKey). It is decrypted with [WebCrypto unwrapKey](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/unwrapKey) when used.
Generating and managing application-specific keys requires careful attention from developers. See ([https://github.com/mogol/flutter_secure_storage/issues/726](https://github.com/mogol/flutter_secure_storage/issues/726)) for more information.

### Linux

You need `libsecret-1-dev` on your machine to build the project, and `libsecret-1-0` to run the application (add it as a dependency after packaging your app). If you are using Snapcraft to build the project, use the following:

```yaml
parts:
  uet-lms:
    source: .
    plugin: flutter
    flutter-target: lib/main.dart
    build-packages:
      - libsecret-1-dev
    stage-packages:
      - libsecret-1-0
```

In addition to `libsecret`, you also need a keyring service. For this, you can use either `gnome-keyring` (for GNOME users), `ksecretsservice` (for KDE users), or other lightweight providers like [`secret-service`](https://github.com/yousefvand/secret-service).

### macOS

You also need to add the Keychain Sharing capability to your macOS runner. To achieve this, please add the following in _both_ `macos/Runner/DebugProfile.entitlements` and `macos/Runner/Release.entitlements` (you need to change both files).

```xml
<key>keychain-access-groups</key>
<array/>
```

If your application is configured to use App Groups, you will need to add the name of the App Group to the `keychain-access-groups` argument above. Failure to do so will result in values appearing to be written successfully but never actually being written at all. For example, if your app has an App Group named "aoeu", then the value above would instead read:

```xml
<key>keychain-access-groups</key>
<array>
	<string>$(AppIdentifierPrefix)aoeu</string>
</array>
```

If you are configuring this value through Xcode, then the string you set in the Keychain Sharing section would simply read "aoeu", with Xcode appending the `$(AppIdentifierPrefix)` when it saves the configuration.

### Windows

You need the C++ ATL libraries installed along with the rest of the Visual Studio Build Tools. Download them from [here](https://visualstudio.microsoft.com/downloads/?q=build+tools) and ensure the C++ ATL component under 'Optional' is also installed.

## Integration Tests

Run the following command from `flutter_secure_storage_x/example` directory:

```shell
flutter test integration_test
```

This command runs tests on the currently active device.
