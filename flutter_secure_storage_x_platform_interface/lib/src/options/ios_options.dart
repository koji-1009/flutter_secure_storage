import 'package:flutter_secure_storage_x_platform_interface/src/options/apple_options.dart';

/// Specific options for iOS platform.
class IOSOptions extends AppleOptions {
  const IOSOptions({
    super.groupId,
    super.accountName,
    super.accessibility,
    super.synchronizable,
  });

  static const IOSOptions defaultOptions = IOSOptions();

  IOSOptions copyWith({
    String? groupId,
    String? accountName,
    KeychainAccessibility? accessibility,
    bool? synchronizable,
  }) => IOSOptions(
    groupId: groupId ?? this.groupId,
    accountName: accountName ?? this.accountName,
    accessibility: accessibility ?? this.accessibility,
    synchronizable: synchronizable ?? this.synchronizable,
  );
}
