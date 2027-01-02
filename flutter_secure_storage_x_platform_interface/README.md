# flutter_secure_storage_x_platform_interface

A common platform interface for the [`flutter_secure_storage_x`][1] plugin.

This interface allows platform-specific implementations of the `flutter_secure_storage_x`
plugin, as well as the plugin itself, to ensure they are supporting the
same interface.

# Usage

To implement a new platform-specific implementation of `flutter_secure_storage_x`, extend
[`FlutterSecureStoragePlatform`][2] with an implementation that performs the
platform-specific behavior, and when you register your plugin, set the default
instance by calling `FlutterSecureStoragePlatform.instance = YourPlatformImplementation();`.

Each method receives a `StorageOptions`, which has the options of every platform. Read only the
options of your platform, such as `options.android`.

There is no default implementation. `FlutterSecureStoragePlatform.instance` throws a `StateError`
until an implementation is registered.

# Note on breaking changes

Strongly prefer non-breaking changes (such as adding a method to the interface)
over breaking changes for this package.

See https://flutter.dev/go/platform-interface-breaking-changes for a discussion
on why a less-clean interface is preferable to a breaking change.

[1]: https://pub.dev/packages/flutter_secure_storage_x
[2]: lib/flutter_secure_storage_x_platform_interface.dart
