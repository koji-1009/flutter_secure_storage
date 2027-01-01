## 3.7.2

 - Update a dependency to the latest release.

## 3.7.1

 - Update a dependency to the latest release.

## 3.7.0

 - Raised minimum supported Flutter to 3.44 or later.

 - **FEAT**(ios,macos): add FlutterFramework SwiftPM dependency. ([83dcbb8d](https://github.com/koji-1009/flutter_secure_storage/commit/83dcbb8d1fbfa57a38b3d6605c887aed605f6f29))

## 3.6.0

 - **FEAT**(windows): migrate to win32 ^6.0.1. ([5aeb6c46](https://github.com/koji-1009/flutter_secure_storage/commit/5aeb6c46391f3a82f7f1eaf27ea8982814cf760d))

## 3.5.2

 - Update a dependency to the latest release.

## 3.5.1

## 3.5.0

 - **FEAT**: Flutter 3.35. ([8fbc402f](https://github.com/koji-1009/flutter_secure_storage/commit/8fbc402fa57790553fe9ab9410ebc6d874b36f8f))

## 3.4.4

 - **REFACTOR**: Update method channel names to use new domain. ([6109404d](https://github.com/koji-1009/flutter_secure_storage/commit/6109404d8b97f883746bb70cc4a76d18619f62f0))
 - **REFACTOR**: Update macos code. ([644f66ea](https://github.com/koji-1009/flutter_secure_storage/commit/644f66ea0dfd008474f76995ca590c488ccf6571))

## 3.4.3

 - Update a dependency to the latest release.

## 3.4.2

 - Update a dependency to the latest release.

## 3.4.1

 - **DOCS**: Update README. ([06b8b28a](https://github.com/koji-1009/flutter_secure_storage/commit/06b8b28a8f787a5dbaa1ce21922161e2a5b70fee))

## 3.4.0

 - **FEAT**: Swift Package Manager. ([a9c0ec14](https://github.com/koji-1009/flutter_secure_storage/commit/a9c0ec14f88586523e0ce3289da10992bd453d23))

## 3.3.0

> Note: This release has breaking changes.

 - **BREAKING** **FEAT**: Update dart and flutter version. ([28413719](https://github.com/koji-1009/flutter_secure_storage/commit/28413719b1aff6159590305afa24601f1f784389))

## 3.2.0

 - **FEAT**: flutter_secure_storage_x. ([667cfeab](https://github.com/koji-1009/flutter_secure_storage/commit/667cfeab1a8c80c26cf9e31da37e5c98a22d5e39))

## 3.1.2
Fixed an issue which caused the readAll and deleteAll to not work properly.

## 3.1.1
Fixed an issue which caused a platform exception when the key does not exists in the keychain.

## 3.1.0
New Features:
* Added isProtectedDataAvailable, A Boolean value that indicates whether content protection is active.

Improvements:
* Use accessibility option for all operations
* Added privacy manifest

## 3.0.1
Update Dart SDK Constraint to support <4.0.0 instead of <3.0.0.

## 3.0.0
Changed minimum macOS version from 10.13 to 10.14 to mach latest Flutter version.

## 2.0.1
Fixed build error.

## 2.0.1
Fixed an issue with the plugin name.

## 2.0.0
- Changed minimum macOS version from 10.11 to 10.13 to mach min Flutter version.
- Upgraded codebase to swift
- Fixed containsKey always returning true

## 1.1.2
Updated flutter_secure_storage_platform_interface to latest version.

## 1.1.1
Fixes a memory leak in the keychain

## 1.1.0
Add containsKey function

## 1.0.0
- Initial macOS implementation
- Removed unused Flutter test and effective_dart dependency