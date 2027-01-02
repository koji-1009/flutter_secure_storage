import 'package:flutter_secure_storage_x_platform_interface/src/options/android_options.dart';
import 'package:flutter_secure_storage_x_platform_interface/src/options/ios_options.dart';
import 'package:flutter_secure_storage_x_platform_interface/src/options/linux_options.dart';
import 'package:flutter_secure_storage_x_platform_interface/src/options/macos_options.dart';
import 'package:flutter_secure_storage_x_platform_interface/src/options/web_options.dart';
import 'package:flutter_secure_storage_x_platform_interface/src/options/windows_options.dart';

/// The options of every platform.
///
/// Each platform implementation reads only the options of its own platform.
class StorageOptions {
  const StorageOptions({
    this.android = AndroidOptions.defaultOptions,
    this.iOS = IOSOptions.defaultOptions,
    this.linux = LinuxOptions.defaultOptions,
    this.macOS = MacOsOptions.defaultOptions,
    this.web = WebOptions.defaultOptions,
    this.windows = WindowsOptions.defaultOptions,
  });

  final AndroidOptions android;
  final IOSOptions iOS;
  final LinuxOptions linux;
  final MacOsOptions macOS;
  final WebOptions web;
  final WindowsOptions windows;
}
