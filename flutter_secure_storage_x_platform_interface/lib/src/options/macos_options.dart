import 'package:flutter_secure_storage_x_platform_interface/src/options/apple_options.dart';

/// Specific options for macOS platform.
class MacOsOptions extends AppleOptions {
  const MacOsOptions({
    super.groupId,
    super.accountName,
    super.accessibility,
    super.synchronizable,
    this.useDataProtectionKeyChain = true,
  });

  static const MacOsOptions defaultOptions = MacOsOptions();

  /// Whether to use the data protection keychain.
  ///
  /// (kSecUseDataProtectionKeychain)
  final bool useDataProtectionKeyChain;

  MacOsOptions copyWith({
    String? groupId,
    String? accountName,
    KeychainAccessibility? accessibility,
    bool? synchronizable,
    bool? useDataProtectionKeyChain,
  }) => MacOsOptions(
    groupId: groupId ?? this.groupId,
    accountName: accountName ?? this.accountName,
    accessibility: accessibility ?? this.accessibility,
    synchronizable: synchronizable ?? this.synchronizable,
    useDataProtectionKeyChain:
        useDataProtectionKeyChain ?? this.useDataProtectionKeyChain,
  );
}
