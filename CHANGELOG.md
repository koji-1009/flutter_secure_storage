# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## 2027-01-01

### Changes

---

Packages with breaking changes:

 - [`flutter_secure_storage_x` - `v15.0.0`](#flutter_secure_storage_x---v1500)
 - [`flutter_secure_storage_x_platform_interface` - `v3.0.0`](#flutter_secure_storage_x_platform_interface---v300)

Packages with other changes:

 - [`flutter_secure_storage_x_linux` - `v1.7.3`](#flutter_secure_storage_x_linux---v173)
 - [`flutter_secure_storage_x_macos` - `v3.7.2`](#flutter_secure_storage_x_macos---v372)
 - [`flutter_secure_storage_x_web` - `v2.4.2`](#flutter_secure_storage_x_web---v242)
 - [`flutter_secure_storage_x_windows` - `v3.6.2`](#flutter_secure_storage_x_windows---v362)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x_linux` - `v1.7.3`
 - `flutter_secure_storage_x_macos` - `v3.7.2`
 - `flutter_secure_storage_x_web` - `v2.4.2`
 - `flutter_secure_storage_x_windows` - `v3.6.2`

---

#### `flutter_secure_storage_x` - `v15.0.0`

 - **DOCS**: Clarify the upgrade path after v14 and move Windows/Linux to v16+. ([191e255b](https://github.com/koji-1009/flutter_secure_storage/commit/191e255b31505b23fd842f7724a7012d9f7dd376))
 - **DOCS**: Update README for v15. ([0b964f43](https://github.com/koji-1009/flutter_secure_storage/commit/0b964f4371814244caa4874fdb7c2500cb12b15c))
 - **BREAKING** **FEAT**: Remove onCupertinoProtectedDataAvailabilityChanged. ([2f97ad3d](https://github.com/koji-1009/flutter_secure_storage/commit/2f97ad3db393afc83abe63819bf1d69f0dd7e675))
 - **BREAKING** **FEAT**: Remove preferencesKeyPrefix and legacy key migration. ([cf7b9990](https://github.com/koji-1009/flutter_secure_storage/commit/cf7b99905edbf7c6d7fb1e463f1b7f3efbd31b67))

#### `flutter_secure_storage_x_platform_interface` - `v3.0.0`

 - **BREAKING** **FEAT**: Remove onCupertinoProtectedDataAvailabilityChanged in platform interface. ([fe7a80ad](https://github.com/koji-1009/flutter_secure_storage/commit/fe7a80adf62423a4515b303709e81ee0a24ba003))


## 2026-11-01

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x_linux` - `v1.7.2`](#flutter_secure_storage_x_linux---v172)
 - [`flutter_secure_storage_x` - `v14.0.2`](#flutter_secure_storage_x---v1402)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x` - `v14.0.2`

---

#### `flutter_secure_storage_x_linux` - `v1.7.2`

 - **FIX**(linux): Replace nlohmann/json with FlJsonMessageCodec. ([56898230](https://github.com/koji-1009/flutter_secure_storage/commit/56898230ea426f36f9baff7e89c83fa66f8fb825))


## 2026-10-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v14.0.1`](#flutter_secure_storage_x---v1401)

---

#### `flutter_secure_storage_x` - `v14.0.1`

 - **FIX**: Handle method calls sequentially in arrival order. ([96e40055](https://github.com/koji-1009/flutter_secure_storage/commit/96e40055c5fcb34612d580966899694c4afcd61d))
 - **FIX**: Use Dispatchers.Default for method call handling. ([4e0df1ab](https://github.com/koji-1009/flutter_secure_storage/commit/4e0df1abfa28e4df10aa19b0d058649c792bae07))
 - **FIX**: Run method call handling on Dispatchers.IO. ([591502ae](https://github.com/koji-1009/flutter_secure_storage/commit/591502ae0ad277b1ea449ffb913749c2546b340d))
 - **FIX**: Run KeyStore encryption and decryption off the main thread. ([880beb1a](https://github.com/koji-1009/flutter_secure_storage/commit/880beb1af659b05212fc181b6ba1ac7ce4e95d68))


## 2026-10-12

### Changes

---

Packages with breaking changes:

 - [`flutter_secure_storage_x` - `v14.0.0`](#flutter_secure_storage_x---v1400)

Packages with other changes:

 - [`flutter_secure_storage_x_platform_interface` - `v2.3.0`](#flutter_secure_storage_x_platform_interface---v230)
 - [`flutter_secure_storage_x_linux` - `v1.7.1`](#flutter_secure_storage_x_linux---v171)
 - [`flutter_secure_storage_x_macos` - `v3.7.1`](#flutter_secure_storage_x_macos---v371)
 - [`flutter_secure_storage_x_web` - `v2.4.1`](#flutter_secure_storage_x_web---v241)
 - [`flutter_secure_storage_x_windows` - `v3.6.1`](#flutter_secure_storage_x_windows---v361)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x_linux` - `v1.7.1`
 - `flutter_secure_storage_x_macos` - `v3.7.1`
 - `flutter_secure_storage_x_web` - `v2.4.1`
 - `flutter_secure_storage_x_windows` - `v3.6.1`

---

#### `flutter_secure_storage_x` - `v14.0.0`

 - Android: Upgrade through v14 before v15 to migrate keys stored with `preferencesKeyPrefix`. See the README for details.

 - **REFACTOR**: Deprecate onCupertinoProtectedDataAvailabilityChanged. ([cca54f2a](https://github.com/koji-1009/flutter_secure_storage/commit/cca54f2a5d04cd7dc7cb3f08078fc2450d509955))
 - **REFACTOR**: Deprecate preferencesKeyPrefix with migration. ([e808b993](https://github.com/koji-1009/flutter_secure_storage/commit/e808b993188454497ec5a33139f29b2533649b6e))
 - **FIX**: Serialize legacy key migration with Mutex. ([5932075f](https://github.com/koji-1009/flutter_secure_storage/commit/5932075f515f9917df7e2035d5eab492a65c5f09))
 - **DOCS**: Use workflow names as badge alt text. ([24783299](https://github.com/koji-1009/flutter_secure_storage/commit/24783299b90a7dac5b8046407bc3846c96bac645))
 - **DOCS**: Add v14 key migration notes to README. ([d70938eb](https://github.com/koji-1009/flutter_secure_storage/commit/d70938eba7ba5d87ff6b8d5c1e278d369a48ab65))
 - **BREAKING** **FEAT**: Remove SharedPreferences support. ([8a050cd1](https://github.com/koji-1009/flutter_secure_storage/commit/8a050cd178d509133193507dbc87a84326a38e41))

#### `flutter_secure_storage_x_platform_interface` - `v2.3.0`

 - **REFACTOR**: Deprecate onCupertinoProtectedDataAvailabilityChanged in platform interface. ([c27675f9](https://github.com/koji-1009/flutter_secure_storage/commit/c27675f90b465b6b10176d1a0d2c1858ead64133))


## 2026-09-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v13.3.0`](#flutter_secure_storage_x---v1330)

---

#### `flutter_secure_storage_x` - `v13.3.0`

 - Raised minimum supported Flutter to 3.47 or later.

 - **FEAT**(android): Migrate to built-in Kotlin. ([d95b1f82](https://github.com/koji-1009/flutter_secure_storage/commit/d95b1f82931bd8115bfa91c72f233fa7f264a330))
 - **DOCS**(android): Fix the minSdk requirement and use the Kotlin DSL. ([d6799839](https://github.com/koji-1009/flutter_secure_storage/commit/d6799839927fe3428e2e3b34bd6b047193d60e25))


## 2026-06-29

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v13.2.0`](#flutter_secure_storage_x---v1320)
 - [`flutter_secure_storage_x_linux` - `v1.7.0`](#flutter_secure_storage_x_linux---v170)
 - [`flutter_secure_storage_x_macos` - `v3.7.0`](#flutter_secure_storage_x_macos---v370)
 - [`flutter_secure_storage_x_platform_interface` - `v2.2.0`](#flutter_secure_storage_x_platform_interface---v220)
 - [`flutter_secure_storage_x_web` - `v2.4.0`](#flutter_secure_storage_x_web---v240)
 - [`flutter_secure_storage_x_windows` - `v3.6.0`](#flutter_secure_storage_x_windows---v360)

---

#### `flutter_secure_storage_x` - `v13.2.0`

 - Raised minimum supported Flutter to 3.44 or later.

 - **FEAT**: Update gadle.kts. ([925f56fe](https://github.com/koji-1009/flutter_secure_storage/commit/925f56fea8526338ecb907fc8d2e4a296060b4f7))
 - **FEAT**(android): support AGP 9. ([d0a36e55](https://github.com/koji-1009/flutter_secure_storage/commit/d0a36e5570c9492d4e7625bdd257194cd47e110c))
 - **FEAT**(ios,macos): add FlutterFramework SwiftPM dependency. ([83dcbb8d](https://github.com/koji-1009/flutter_secure_storage/commit/83dcbb8d1fbfa57a38b3d6605c887aed605f6f29))

#### `flutter_secure_storage_x_linux` - `v1.7.0`

 - Raised minimum supported Flutter to 3.44 or later.

#### `flutter_secure_storage_x_macos` - `v3.7.0`

 - Raised minimum supported Flutter to 3.44 or later.

 - **FEAT**(ios,macos): add FlutterFramework SwiftPM dependency. ([83dcbb8d](https://github.com/koji-1009/flutter_secure_storage/commit/83dcbb8d1fbfa57a38b3d6605c887aed605f6f29))

#### `flutter_secure_storage_x_platform_interface` - `v2.2.0`

 - Raised minimum supported Flutter to 3.44 or later.

#### `flutter_secure_storage_x_web` - `v2.4.0`

 - Raised minimum supported Flutter to 3.44 or later.

#### `flutter_secure_storage_x_windows` - `v3.6.0`

 - Raised minimum supported Flutter to 3.44 or later.


## 2026-06-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v13.1.0`](#flutter_secure_storage_x---v1310)
 - [`flutter_secure_storage_x_linux` - `v1.6.0`](#flutter_secure_storage_x_linux---v160)
 - [`flutter_secure_storage_x_macos` - `v3.6.0`](#flutter_secure_storage_x_macos---v360)
 - [`flutter_secure_storage_x_platform_interface` - `v2.1.0`](#flutter_secure_storage_x_platform_interface---v210)
 - [`flutter_secure_storage_x_web` - `v2.3.0`](#flutter_secure_storage_x_web---v230)
 - [`flutter_secure_storage_x_windows` - `v3.5.0`](#flutter_secure_storage_x_windows---v350)

---

#### `flutter_secure_storage_x` - `v13.1.0`

 - **FEAT**(windows): migrate to win32 ^6.0.1. ([5aeb6c46](https://github.com/koji-1009/flutter_secure_storage/commit/5aeb6c46391f3a82f7f1eaf27ea8982814cf760d))
 - **DOCS**(android): drop stale v12-era Recommended Configuration note. ([080e68b1](https://github.com/koji-1009/flutter_secure_storage/commit/080e68b1b59cbf2835ea565a8d675d1f606b10d1))
 - **DOCS**(android): document Auto Backup exclusion for DataStore. ([f1b3331e](https://github.com/koji-1009/flutter_secure_storage/commit/f1b3331e80eb8b5f84d1f8ca9630de810631c2ce))

#### `flutter_secure_storage_x_linux` - `v1.6.0`

 - **FEAT**(windows): migrate to win32 ^6.0.1. ([5aeb6c46](https://github.com/koji-1009/flutter_secure_storage/commit/5aeb6c46391f3a82f7f1eaf27ea8982814cf760d))

#### `flutter_secure_storage_x_macos` - `v3.6.0`

 - **FEAT**(windows): migrate to win32 ^6.0.1. ([5aeb6c46](https://github.com/koji-1009/flutter_secure_storage/commit/5aeb6c46391f3a82f7f1eaf27ea8982814cf760d))

#### `flutter_secure_storage_x_platform_interface` - `v2.1.0`

 - **FEAT**(windows): migrate to win32 ^6.0.1. ([5aeb6c46](https://github.com/koji-1009/flutter_secure_storage/commit/5aeb6c46391f3a82f7f1eaf27ea8982814cf760d))

#### `flutter_secure_storage_x_web` - `v2.3.0`

 - **FEAT**(windows): migrate to win32 ^6.0.1. ([5aeb6c46](https://github.com/koji-1009/flutter_secure_storage/commit/5aeb6c46391f3a82f7f1eaf27ea8982814cf760d))

#### `flutter_secure_storage_x_windows` - `v3.5.0`

 - **FEAT**(windows): migrate to win32 ^6.0.1. ([5aeb6c46](https://github.com/koji-1009/flutter_secure_storage/commit/5aeb6c46391f3a82f7f1eaf27ea8982814cf760d))


## 2026-04-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x_platform_interface` - `v2.0.0`](#flutter_secure_storage_x_platform_interface---v200)
 - [`flutter_secure_storage_x` - `v13.0.1`](#flutter_secure_storage_x---v1301)
 - [`flutter_secure_storage_x_linux` - `v1.5.2`](#flutter_secure_storage_x_linux---v152)
 - [`flutter_secure_storage_x_macos` - `v3.5.2`](#flutter_secure_storage_x_macos---v352)
 - [`flutter_secure_storage_x_web` - `v2.2.2`](#flutter_secure_storage_x_web---v222)
 - [`flutter_secure_storage_x_windows` - `v3.4.2`](#flutter_secure_storage_x_windows---v342)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x` - `v13.0.1`
 - `flutter_secure_storage_x_linux` - `v1.5.2`
 - `flutter_secure_storage_x_macos` - `v3.5.2`
 - `flutter_secure_storage_x_web` - `v2.2.2`
 - `flutter_secure_storage_x_windows` - `v3.4.2`

---

#### `flutter_secure_storage_x_platform_interface` - `v2.0.0`


## 2026-04-05

### Changes

---

Packages with breaking changes:

 - [`flutter_secure_storage_x` - `v13.0.0`](#flutter_secure_storage_x---v1300)

Packages with other changes:

 - There are no other changes in this release.

---

#### `flutter_secure_storage_x` - `v13.0.0`

 - **BREAKING** **FEAT**: Set AndroidOptions dataStore default value to true. ([d0ad0355](https://github.com/koji-1009/flutter_secure_storage/commit/d0ad0355faebaff329439725b0ab21e2ab750f9a))
 - **BREAKING** **FEAT**: Change package name. ([dec7eea0](https://github.com/koji-1009/flutter_secure_storage/commit/dec7eea08ba9771950dbc0584ad42b105a4bb331))
 - **BREAKING** **FEAT**: Remove deprecated ciphering and storage migration mechanisms. ([1d8b2ea2](https://github.com/koji-1009/flutter_secure_storage/commit/1d8b2ea2ccefb30b49d6c889151d2b786754c858))


## 2026-03-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v12.1.5+0`](#flutter_secure_storage_x---v12150)

---

#### `flutter_secure_storage_x` - `v12.1.5+0`

 - Fix changelog


## 2026-03-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v12.1.5`](#flutter_secure_storage_x---v1215)

---

#### `flutter_secure_storage_x` - `v12.1.5`

 - **FIX**: Downgrade datastore-preferences to 1.1.7 for 16KB compatibility. ([0d05f0d7](https://github.com/koji-1009/flutter_secure_storage/commit/0d05f0d7923fe43820b2a601df51c7f4ec970bbf))
 

## 2026-02-22

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v12.1.4`](#flutter_secure_storage_x---v1214)

---

#### `flutter_secure_storage_x` - `v12.1.4`

 - **REFACTOR**: replace UIApplicationDelegate callbacks with NotificationCenter. ([7ee12c5e](https://github.com/koji-1009/flutter_secure_storage/commit/7ee12c5e22460b8f6ae5dd3197da8196a65ab60a))


## 2026-02-16

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v12.1.3`](#flutter_secure_storage_x---v1213)

---

#### `flutter_secure_storage_x` - `v12.1.3`

 - **FIX**: Ensure backward compatibility for value decoding. ([32d98470](https://github.com/koji-1009/flutter_secure_storage/commit/32d984703c926d386a913056cb3b5f568ff284c7))


## 2026-02-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v12.1.2`](#flutter_secure_storage_x---v1212)
 - [`flutter_secure_storage_x_linux` - `v1.5.1`](#flutter_secure_storage_x_linux---v151)
 - [`flutter_secure_storage_x_macos` - `v3.5.1`](#flutter_secure_storage_x_macos---v351)
 - [`flutter_secure_storage_x_web` - `v2.2.1`](#flutter_secure_storage_x_web---v221)
 - [`flutter_secure_storage_x_windows` - `v3.4.1`](#flutter_secure_storage_x_windows---v341)

---

#### `flutter_secure_storage_x` - `v12.1.2`

 - Update README to document migration strategy and versioning roadmap.

 - **DOCS**: Add critical Android migration warnings and steps for v12 and v13. ([d7c7581b](https://github.com/koji-1009/flutter_secure_storage/commit/d7c7581b87a789cb31d96a257e71c034f67d66d3))

#### `flutter_secure_storage_x_linux` - `v1.5.1`

#### `flutter_secure_storage_x_macos` - `v3.5.1`

#### `flutter_secure_storage_x_web` - `v2.2.1`

#### `flutter_secure_storage_x_windows` - `v3.4.1`


## 2026-02-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v12.1.1`](#flutter_secure_storage_x---v1211)

---

#### `flutter_secure_storage_x` - `v12.1.1`

 - **DOCS**: Add detailed roadmap for Android, Windows, and Linux. ([58c39ca7](https://github.com/koji-1009/flutter_secure_storage/commit/58c39ca7fbe3db7e3f4bc59adccc4df183d095be))


## 2026-02-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v12.1.0`](#flutter_secure_storage_x---v1210)
 - [`flutter_secure_storage_x_linux` - `v1.5.0`](#flutter_secure_storage_x_linux---v150)
 - [`flutter_secure_storage_x_macos` - `v3.5.0`](#flutter_secure_storage_x_macos---v350)
 - [`flutter_secure_storage_x_platform_interface` - `v1.5.0`](#flutter_secure_storage_x_platform_interface---v150)
 - [`flutter_secure_storage_x_web` - `v2.2.0`](#flutter_secure_storage_x_web---v220)
 - [`flutter_secure_storage_x_windows` - `v3.4.0`](#flutter_secure_storage_x_windows---v340)

---

#### `flutter_secure_storage_x` - `v12.1.0`

 - **REFACTOR**: Remove platform package. ([4a2804b5](https://github.com/koji-1009/flutter_secure_storage/commit/4a2804b5fa1ba327dde91f87993413beedde21df))
 - **REFACTOR**: dart format. ([7bff643c](https://github.com/koji-1009/flutter_secure_storage/commit/7bff643c7c9392546a6a006328bdfaa6d6db71bd))
 - **FEAT**: Flutter 3.35. ([8fbc402f](https://github.com/koji-1009/flutter_secure_storage/commit/8fbc402fa57790553fe9ab9410ebc6d874b36f8f))

#### `flutter_secure_storage_x_linux` - `v1.5.0`

 - **FEAT**: Flutter 3.35. ([8fbc402f](https://github.com/koji-1009/flutter_secure_storage/commit/8fbc402fa57790553fe9ab9410ebc6d874b36f8f))

#### `flutter_secure_storage_x_macos` - `v3.5.0`

 - **FEAT**: Flutter 3.35. ([8fbc402f](https://github.com/koji-1009/flutter_secure_storage/commit/8fbc402fa57790553fe9ab9410ebc6d874b36f8f))

#### `flutter_secure_storage_x_platform_interface` - `v1.5.0`

 - **REFACTOR**: Remove platform package. ([4a2804b5](https://github.com/koji-1009/flutter_secure_storage/commit/4a2804b5fa1ba327dde91f87993413beedde21df))
 - **REFACTOR**: dart format. ([7bff643c](https://github.com/koji-1009/flutter_secure_storage/commit/7bff643c7c9392546a6a006328bdfaa6d6db71bd))
 - **FEAT**: Flutter 3.35. ([8fbc402f](https://github.com/koji-1009/flutter_secure_storage/commit/8fbc402fa57790553fe9ab9410ebc6d874b36f8f))

#### `flutter_secure_storage_x_web` - `v2.2.0`

 - **REFACTOR**: dart format. ([7bff643c](https://github.com/koji-1009/flutter_secure_storage/commit/7bff643c7c9392546a6a006328bdfaa6d6db71bd))
 - **FEAT**: Flutter 3.35. ([8fbc402f](https://github.com/koji-1009/flutter_secure_storage/commit/8fbc402fa57790553fe9ab9410ebc6d874b36f8f))

#### `flutter_secure_storage_x_windows` - `v3.4.0`

 - **REFACTOR**: dart format. ([7bff643c](https://github.com/koji-1009/flutter_secure_storage/commit/7bff643c7c9392546a6a006328bdfaa6d6db71bd))
 - **FEAT**: Flutter 3.35. ([8fbc402f](https://github.com/koji-1009/flutter_secure_storage/commit/8fbc402fa57790553fe9ab9410ebc6d874b36f8f))


## 2025-12-22

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v12.0.0`](#flutter_secure_storage_x---v1200)
 - [`flutter_secure_storage_x_linux` - `v1.4.5`](#flutter_secure_storage_x_linux---v145)
 - [`flutter_secure_storage_x_macos` - `v3.4.4`](#flutter_secure_storage_x_macos---v344)
 - [`flutter_secure_storage_x_platform_interface` - `v1.4.2`](#flutter_secure_storage_x_platform_interface---v142)
 - [`flutter_secure_storage_x_windows` - `v3.3.7`](#flutter_secure_storage_x_windows---v337)
 - [`flutter_secure_storage_x_web` - `v2.1.5`](#flutter_secure_storage_x_web---v215)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x_web` - `v2.1.5`

---

#### `flutter_secure_storage_x` - `v12.0.0`

 - This major version update introduces several significant internal changes to enhance security and performance. On the Android platform, the encryption process, previously implemented independently, has been fully unified into the more secure Android-standard KeyStore system. Existing data saved by the app will be automatically migrated to the new encryption format upon first access. However, please note that this migration support is scheduled to be removed in a future version. Furthermore, Keychain access processing has been comprehensively improved on both iOS and macOS, leading to more efficient and stable operation.

 - **REFACTOR**: Update method channel names to use new domain. ([6109404d](https://github.com/koji-1009/flutter_secure_storage/commit/6109404d8b97f883746bb70cc4a76d18619f62f0))
 - **REFACTOR**: Update ios code. ([ccc9a22d](https://github.com/koji-1009/flutter_secure_storage/commit/ccc9a22deac5b20af5159d63c2fa5ad6a09cd7ad))
 - **FIX**: Modify secretKey. ([5eac7c24](https://github.com/koji-1009/flutter_secure_storage/commit/5eac7c2428330aaf8f5e290ccd1fb374aa4668d5))
 - **FIX**: deleteAll and write. ([3a79e85d](https://github.com/koji-1009/flutter_secure_storage/commit/3a79e85dc24db0031273a44bbaf3d1df4c25d2e3))
 - **FIX**: Remove old code. ([8cfeb9c9](https://github.com/koji-1009/flutter_secure_storage/commit/8cfeb9c96abbb8bdbd7ec4b923073bd7dc7b29f5))
 - **FEAT**: Update datastore-preferences. ([c3b507cc](https://github.com/koji-1009/flutter_secure_storage/commit/c3b507cc4e366b94f4144d74c318d8291e123e65))
 - **FEAT**: Add new KeyStore encryption. ([af1ed0ac](https://github.com/koji-1009/flutter_secure_storage/commit/af1ed0acc2918f77d8e15f1d03c460afd6667fd5))

#### `flutter_secure_storage_x_linux` - `v1.4.5`

 - **REFACTOR**: Update method channel names to use new domain. ([6109404d](https://github.com/koji-1009/flutter_secure_storage/commit/6109404d8b97f883746bb70cc4a76d18619f62f0))
 - **FIX**: Add APPLICATION_ID. ([385f381e](https://github.com/koji-1009/flutter_secure_storage/commit/385f381e8cc2036d24281437bd39d6fd532a60c9))

#### `flutter_secure_storage_x_macos` - `v3.4.4`

 - **REFACTOR**: Update method channel names to use new domain. ([6109404d](https://github.com/koji-1009/flutter_secure_storage/commit/6109404d8b97f883746bb70cc4a76d18619f62f0))
 - **REFACTOR**: Update macos code. ([644f66ea](https://github.com/koji-1009/flutter_secure_storage/commit/644f66ea0dfd008474f76995ca590c488ccf6571))

#### `flutter_secure_storage_x_platform_interface` - `v1.4.2`

 - **REFACTOR**: Update method channel names to use new domain. ([6109404d](https://github.com/koji-1009/flutter_secure_storage/commit/6109404d8b97f883746bb70cc4a76d18619f62f0))

#### `flutter_secure_storage_x_windows` - `v3.3.7`

 - **REFACTOR**: Update method channel names to use new domain. ([6109404d](https://github.com/koji-1009/flutter_secure_storage/commit/6109404d8b97f883746bb70cc4a76d18619f62f0))


## 2025-07-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v11.3.0`](#flutter_secure_storage_x---v1130)

---

#### `flutter_secure_storage_x` - `v11.3.0`

 - **REFACTOR**: Code cleanup and improve error handling. ([16702f78](https://github.com/koji-1009/flutter_secure_storage/commit/16702f7825bb4f9b071f52d2fe6f1d9a49e5046f))
 - **FEAT**: Use Dispatchers.Main. ([c4c4b68f](https://github.com/koji-1009/flutter_secure_storage/commit/c4c4b68f19f5b71020a49923d4c2282e320a71f8))


## 2025-07-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v11.2.0`](#flutter_secure_storage_x---v1120)

---

#### `flutter_secure_storage_x` - `v11.2.0`

 - **FIX**: Use stackTraceToString. ([69088e35](https://github.com/koji-1009/flutter_secure_storage/commit/69088e35ad087acfb3e9a2a4f6aa28a80d9eeb74))
 - **FEAT**: Kotlin Coroutines. ([55fe402f](https://github.com/koji-1009/flutter_secure_storage/commit/55fe402f9d0ef3f8c0ea4a95fc35df28892ea470))
 - **FEAT**: TargetSDK 35. ([139c723a](https://github.com/koji-1009/flutter_secure_storage/commit/139c723ab6ac25fa0736b372245113cf8c56f635))


## 2025-06-26

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v11.1.0`](#flutter_secure_storage_x---v1110)

---

#### `flutter_secure_storage_x` - `v11.1.0`

 - **FEAT**: DataStore v1.1.7. ([2786c155](https://github.com/koji-1009/flutter_secure_storage/commit/2786c155575ea0816c07f1e73193ce293393c480))


## 2025-05-31

### Changes

---

Packages with breaking changes:

 - [`flutter_secure_storage_x` - `v11.0.0`](#flutter_secure_storage_x---v1100)

Packages with other changes:

 - There are no other changes in this release.

---

#### `flutter_secure_storage_x` - `v11.0.0`

 - **BREAKING** **FEAT**: Remove EncryptedSharedPreferences. ([54b48c7b](https://github.com/koji-1009/flutter_secure_storage/commit/54b48c7b726965d0c52a9784492a397edbf8ec1d))


## 2025-05-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x_web` - `v2.1.4`](#flutter_secure_storage_x_web---v214)
 - [`flutter_secure_storage_x_windows` - `v3.3.6`](#flutter_secure_storage_x_windows---v336)
 - [`flutter_secure_storage_x` - `v10.2.3`](#flutter_secure_storage_x---v1023)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x` - `v10.2.3`

---

#### `flutter_secure_storage_x_web` - `v2.1.4`

 - **FIX**: Deprecated api. ([ef8d9487](https://github.com/koji-1009/flutter_secure_storage/commit/ef8d9487460a8fd327fc57f59cf79547b62e7193))

#### `flutter_secure_storage_x_windows` - `v3.3.6`

 - **FIX**: ignore deprecated member use warning. ([ea0f58d8](https://github.com/koji-1009/flutter_secure_storage/commit/ea0f58d88d35478552cc52ab03c278c2a72a9d2e))


## 2024-11-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v10.2.2`](#flutter_secure_storage_x---v1022)
 - [`flutter_secure_storage_x_linux` - `v1.4.4`](#flutter_secure_storage_x_linux---v144)
 - [`flutter_secure_storage_x_platform_interface` - `v1.4.1`](#flutter_secure_storage_x_platform_interface---v141)
 - [`flutter_secure_storage_x_macos` - `v3.4.3`](#flutter_secure_storage_x_macos---v343)
 - [`flutter_secure_storage_x_windows` - `v3.3.5`](#flutter_secure_storage_x_windows---v335)
 - [`flutter_secure_storage_x_web` - `v2.1.3`](#flutter_secure_storage_x_web---v213)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x_macos` - `v3.4.3`
 - `flutter_secure_storage_x_windows` - `v3.3.5`
 - `flutter_secure_storage_x_web` - `v2.1.3`

---

#### `flutter_secure_storage_x` - `v10.2.2`

 - **FIX**: Fix linux implementation to pass test. ([869eddbc](https://github.com/koji-1009/flutter_secure_storage/commit/869eddbc09f200be104aa63f03aa196bb1040f8f))

#### `flutter_secure_storage_x_linux` - `v1.4.4`

 - **FIX**: Fix linux implementation to pass test. ([869eddbc](https://github.com/koji-1009/flutter_secure_storage/commit/869eddbc09f200be104aa63f03aa196bb1040f8f))

#### `flutter_secure_storage_x_platform_interface` - `v1.4.1`

 - **FIX**: Fix linux implementation to pass test. ([869eddbc](https://github.com/koji-1009/flutter_secure_storage/commit/869eddbc09f200be104aa63f03aa196bb1040f8f))


## 2024-11-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x_windows` - `v3.3.4`](#flutter_secure_storage_x_windows---v334)
 - [`flutter_secure_storage_x` - `v10.2.1`](#flutter_secure_storage_x---v1021)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x` - `v10.2.1`

---

#### `flutter_secure_storage_x_windows` - `v3.3.4`

 - Bump "flutter_secure_storage_x_windows" to `3.3.4`.


## 2024-11-11

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v10.2.0`](#flutter_secure_storage_x---v1020)

---

#### `flutter_secure_storage_x` - `v10.2.0`

 - **REFACTOR**: Simplify nil check. ([5a0ad611](https://github.com/koji-1009/flutter_secure_storage/commit/5a0ad61156cb98ab10da68566beb26c734d88c81))
 - **REFACTOR**: Check by whether the value can be retrieved. ([d063698d](https://github.com/koji-1009/flutter_secure_storage/commit/d063698d0a18fbeaa6183020d01c1c0761c8372a))
 - **FEAT**: Use serial queue. ([0aeec0c7](https://github.com/koji-1009/flutter_secure_storage/commit/0aeec0c776e58188b72ae7889156973644e0a7df))


## 2024-11-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x_linux` - `v1.4.3`](#flutter_secure_storage_x_linux---v143)
 - [`flutter_secure_storage_x` - `v10.1.1`](#flutter_secure_storage_x---v1011)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x` - `v10.1.1`

---

#### `flutter_secure_storage_x_linux` - `v1.4.3`

 - **FIX**: linux plugin. ([0b73d9c7](https://github.com/koji-1009/flutter_secure_storage/commit/0b73d9c7c72de15e7019a1aba017518f258a4d17))


## 2024-10-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v10.1.0`](#flutter_secure_storage_x---v1010)
 - [`flutter_secure_storage_x_platform_interface` - `v1.4.0`](#flutter_secure_storage_x_platform_interface---v140)
 - [`flutter_secure_storage_x_web` - `v2.1.2`](#flutter_secure_storage_x_web---v212)
 - [`flutter_secure_storage_x_windows` - `v3.3.3`](#flutter_secure_storage_x_windows---v333)
 - [`flutter_secure_storage_x_linux` - `v1.4.2`](#flutter_secure_storage_x_linux---v142)
 - [`flutter_secure_storage_x_macos` - `v3.4.2`](#flutter_secure_storage_x_macos---v342)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

 - `flutter_secure_storage_x_linux` - `v1.4.2`
 - `flutter_secure_storage_x_macos` - `v3.4.2`

---

#### `flutter_secure_storage_x` - `v10.1.0`

 - **REFACTOR**: Code cleanup. ([00105189](https://github.com/koji-1009/flutter_secure_storage/commit/00105189eed63fd852a69a9383ac260db05b5696))
 - **FEAT**: Support WASM. ([1bc3da1c](https://github.com/koji-1009/flutter_secure_storage/commit/1bc3da1cba448761aa4a01fd2e9133eacd0dd7b1))

#### `flutter_secure_storage_x_platform_interface` - `v1.4.0`

 - **REFACTOR**: Code cleanup. ([00105189](https://github.com/koji-1009/flutter_secure_storage/commit/00105189eed63fd852a69a9383ac260db05b5696))
 - **FEAT**: Support WASM. ([1bc3da1c](https://github.com/koji-1009/flutter_secure_storage/commit/1bc3da1cba448761aa4a01fd2e9133eacd0dd7b1))

#### `flutter_secure_storage_x_web` - `v2.1.2`

 - **REFACTOR**: Code cleanup. ([e13f3982](https://github.com/koji-1009/flutter_secure_storage/commit/e13f39824bb0bee6125a2cd731e0da1cade44bac))

#### `flutter_secure_storage_x_windows` - `v3.3.3`

 - **REFACTOR**: Code cleanup. ([00105189](https://github.com/koji-1009/flutter_secure_storage/commit/00105189eed63fd852a69a9383ac260db05b5696))


## 2024-10-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v10.0.1`](#flutter_secure_storage_x---v1001)
 - [`flutter_secure_storage_x_linux` - `v1.4.1`](#flutter_secure_storage_x_linux---v141)
 - [`flutter_secure_storage_x_macos` - `v3.4.1`](#flutter_secure_storage_x_macos---v341)
 - [`flutter_secure_storage_x_platform_interface` - `v1.3.1`](#flutter_secure_storage_x_platform_interface---v131)
 - [`flutter_secure_storage_x_web` - `v2.1.1`](#flutter_secure_storage_x_web---v211)
 - [`flutter_secure_storage_x_windows` - `v3.3.2`](#flutter_secure_storage_x_windows---v332)

---

#### `flutter_secure_storage_x` - `v10.0.1`

 - **DOCS**: Update README. ([06b8b28a](https://github.com/koji-1009/flutter_secure_storage/commit/06b8b28a8f787a5dbaa1ce21922161e2a5b70fee))

#### `flutter_secure_storage_x_linux` - `v1.4.1`

 - **DOCS**: Update README. ([06b8b28a](https://github.com/koji-1009/flutter_secure_storage/commit/06b8b28a8f787a5dbaa1ce21922161e2a5b70fee))

#### `flutter_secure_storage_x_macos` - `v3.4.1`

 - **DOCS**: Update README. ([06b8b28a](https://github.com/koji-1009/flutter_secure_storage/commit/06b8b28a8f787a5dbaa1ce21922161e2a5b70fee))

#### `flutter_secure_storage_x_platform_interface` - `v1.3.1`

 - **DOCS**: Update README. ([06b8b28a](https://github.com/koji-1009/flutter_secure_storage/commit/06b8b28a8f787a5dbaa1ce21922161e2a5b70fee))

#### `flutter_secure_storage_x_web` - `v2.1.1`

 - **DOCS**: Update README. ([06b8b28a](https://github.com/koji-1009/flutter_secure_storage/commit/06b8b28a8f787a5dbaa1ce21922161e2a5b70fee))

#### `flutter_secure_storage_x_windows` - `v3.3.2`

 - **DOCS**: Update README. ([06b8b28a](https://github.com/koji-1009/flutter_secure_storage/commit/06b8b28a8f787a5dbaa1ce21922161e2a5b70fee))


## 2024-10-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x` - `v10.0.0`](#flutter_secure_storage_x---v1000)
 - [`flutter_secure_storage_x_macos` - `v3.4.0`](#flutter_secure_storage_x_macos---v340)
 - [`flutter_secure_storage_x_windows` - `v3.3.1`](#flutter_secure_storage_x_windows---v331)

---

#### `flutter_secure_storage_x` - `v10.0.0`

 - Change minimum Android SDK version to 23 and iOS version to 12.0. Android supports DataStore, iOS supports Swift Package Manager.

 - **REFACTOR**: minor fix. ([9f30fe4a](https://github.com/koji-1009/flutter_secure_storage/commit/9f30fe4adbd295b45da34f38d0c40b43760b3512))
 - **REFACTOR**: Code cleanup. ([6cbcd5da](https://github.com/koji-1009/flutter_secure_storage/commit/6cbcd5da2152bf73b03b84fff1952be681c016f7))
 - **REFACTOR**: Fix todo. ([29cf145d](https://github.com/koji-1009/flutter_secure_storage/commit/29cf145dde3ad152f9830456468d4861fabc365a))
 - **REFACTOR**: Remove unncessary if block ([#15](https://github.com/koji-1009/flutter_secure_storage/issues/15)). ([3f6ad6e9](https://github.com/koji-1009/flutter_secure_storage/commit/3f6ad6e91e927d5abcf974368151d0be8c867128))
 - **FIX**: integration test. ([e05ba8c6](https://github.com/koji-1009/flutter_secure_storage/commit/e05ba8c6c6b7b7c6c8a0a8216190e4d62c42deeb))
 - **FIX**: Fix deprecated members. ([8d9e5f41](https://github.com/koji-1009/flutter_secure_storage/commit/8d9e5f411af101cca97a119ca05d505e8c9424c8))
 - **FEAT**: Swift Package Manager. ([a9c0ec14](https://github.com/koji-1009/flutter_secure_storage/commit/a9c0ec14f88586523e0ce3289da10992bd453d23))
 - **FEAT**: DataStore. ([852e696a](https://github.com/koji-1009/flutter_secure_storage/commit/852e696a45f209cca18d201a18cb8e754fc038fc))
 - **FEAT**: Move kotlin dir. ([3d4402ec](https://github.com/koji-1009/flutter_secure_storage/commit/3d4402ecb56f41f4be1c26b1ac5d49ebe6b7599b))
 - **FEAT**: Convert to kotlin (plugin). ([71e4d46e](https://github.com/koji-1009/flutter_secure_storage/commit/71e4d46e954de9922ade0254c3c8d1e8d8b93e3b))
 - **FEAT**: Convert to kotlin (ciphers). ([5adb8964](https://github.com/koji-1009/flutter_secure_storage/commit/5adb8964f1199e3830b4b4246007ab9218ca0c99))
 - **FEAT**: Set min sdk 23. ([0417be2b](https://github.com/koji-1009/flutter_secure_storage/commit/0417be2be197e2427279f297c96b3eba4a0073aa))
 - **FEAT**: Update gradle files. ([5cfdb803](https://github.com/koji-1009/flutter_secure_storage/commit/5cfdb8033a17933cc51950b324d38ab4c0b4574c))
 - **FEAT**: Update example project by flutter 3.24. ([e0159fac](https://github.com/koji-1009/flutter_secure_storage/commit/e0159facf8129cfbb7ef86317afd8ca34aa1ee1c))

#### `flutter_secure_storage_x_macos` - `v3.4.0`

 - **FEAT**: Swift Package Manager. ([a9c0ec14](https://github.com/koji-1009/flutter_secure_storage/commit/a9c0ec14f88586523e0ce3289da10992bd453d23))

#### `flutter_secure_storage_x_windows` - `v3.3.1`

 - **REFACTOR**: Fix todo. ([29cf145d](https://github.com/koji-1009/flutter_secure_storage/commit/29cf145dde3ad152f9830456468d4861fabc365a))
 - **FIX**: Fix deprecated members. ([8d9e5f41](https://github.com/koji-1009/flutter_secure_storage/commit/8d9e5f411af101cca97a119ca05d505e8c9424c8))


## 2024-10-06

### Changes

---

Packages with breaking changes:

 - [`flutter_secure_storage_x` - `v9.4.0`](#flutter_secure_storage_x---v940)
 - [`flutter_secure_storage_x_linux` - `v1.4.0`](#flutter_secure_storage_x_linux---v140)
 - [`flutter_secure_storage_x_macos` - `v3.3.0`](#flutter_secure_storage_x_macos---v330)
 - [`flutter_secure_storage_x_platform_interface` - `v1.3.0`](#flutter_secure_storage_x_platform_interface---v130)
 - [`flutter_secure_storage_x_web` - `v2.1.0`](#flutter_secure_storage_x_web---v210)
 - [`flutter_secure_storage_x_windows` - `v3.3.0`](#flutter_secure_storage_x_windows---v330)

Packages with other changes:

 - There are no other changes in this release.

---

#### `flutter_secure_storage_x` - `v9.4.0`

 - **REFACTOR**: fix deprecated. ([105f8024](https://github.com/koji-1009/flutter_secure_storage/commit/105f8024ac8b8b4865aa38aa56edc7b7709dc99b))
 - **REFACTOR**: dart lint fix. ([03f859de](https://github.com/koji-1009/flutter_secure_storage/commit/03f859deaa57d3a1d16fe514f9fc3776ba991735))
 - **BREAKING** **FEAT**: Update dart and flutter version. ([28413719](https://github.com/koji-1009/flutter_secure_storage/commit/28413719b1aff6159590305afa24601f1f784389))

#### `flutter_secure_storage_x_linux` - `v1.4.0`

 - **BREAKING** **FEAT**: Update dart and flutter version. ([28413719](https://github.com/koji-1009/flutter_secure_storage/commit/28413719b1aff6159590305afa24601f1f784389))

#### `flutter_secure_storage_x_macos` - `v3.3.0`

 - **BREAKING** **FEAT**: Update dart and flutter version. ([28413719](https://github.com/koji-1009/flutter_secure_storage/commit/28413719b1aff6159590305afa24601f1f784389))

#### `flutter_secure_storage_x_platform_interface` - `v1.3.0`

 - **BREAKING** **FEAT**: Update dart and flutter version. ([28413719](https://github.com/koji-1009/flutter_secure_storage/commit/28413719b1aff6159590305afa24601f1f784389))

#### `flutter_secure_storage_x_web` - `v2.1.0`

 - **BREAKING** **FEAT**: Update dart and flutter version. ([28413719](https://github.com/koji-1009/flutter_secure_storage/commit/28413719b1aff6159590305afa24601f1f784389))

#### `flutter_secure_storage_x_windows` - `v3.3.0`

 - **REFACTOR**: dart lint fix. ([03f859de](https://github.com/koji-1009/flutter_secure_storage/commit/03f859deaa57d3a1d16fe514f9fc3776ba991735))
 - **BREAKING** **FEAT**: Update dart and flutter version. ([28413719](https://github.com/koji-1009/flutter_secure_storage/commit/28413719b1aff6159590305afa24601f1f784389))


## 2024-10-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`flutter_secure_storage_x_web` - `v2.0.0`](#flutter_secure_storage_x_web---v200)
 - [`flutter_secure_storage_x` - `v9.3.0`](#flutter_secure_storage_x---v930)
 - [`flutter_secure_storage_x_linux` - `v1.3.0`](#flutter_secure_storage_x_linux---v130)
 - [`flutter_secure_storage_x_macos` - `v3.2.0`](#flutter_secure_storage_x_macos---v320)
 - [`flutter_secure_storage_x_platform_interface` - `v1.2.0`](#flutter_secure_storage_x_platform_interface---v120)
 - [`flutter_secure_storage_x_windows` - `v3.2.0`](#flutter_secure_storage_x_windows---v320)

---

#### `flutter_secure_storage_x_web` - `v2.0.0`

 - **FEAT**: flutter_secure_storage_x. ([667cfeab](https://github.com/koji-1009/flutter_secure_storage/commit/667cfeab1a8c80c26cf9e31da37e5c98a22d5e39))

#### `flutter_secure_storage_x` - `v9.3.0`

 - **FEAT**: flutter_secure_storage_x. ([667cfeab](https://github.com/koji-1009/flutter_secure_storage/commit/667cfeab1a8c80c26cf9e31da37e5c98a22d5e39))

#### `flutter_secure_storage_x_linux` - `v1.3.0`

 - **FEAT**: flutter_secure_storage_x. ([667cfeab](https://github.com/koji-1009/flutter_secure_storage/commit/667cfeab1a8c80c26cf9e31da37e5c98a22d5e39))

#### `flutter_secure_storage_x_macos` - `v3.2.0`

 - **FEAT**: flutter_secure_storage_x. ([667cfeab](https://github.com/koji-1009/flutter_secure_storage/commit/667cfeab1a8c80c26cf9e31da37e5c98a22d5e39))

#### `flutter_secure_storage_x_platform_interface` - `v1.2.0`

 - **FEAT**: flutter_secure_storage_x. ([667cfeab](https://github.com/koji-1009/flutter_secure_storage/commit/667cfeab1a8c80c26cf9e31da37e5c98a22d5e39))

#### `flutter_secure_storage_x_windows` - `v3.2.0`

 - **FEAT**: flutter_secure_storage_x. ([667cfeab](https://github.com/koji-1009/flutter_secure_storage/commit/667cfeab1a8c80c26cf9e31da37e5c98a22d5e39))

