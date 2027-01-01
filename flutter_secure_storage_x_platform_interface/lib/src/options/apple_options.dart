// ignore_for_file: constant_identifier_names

/// KeyChain accessibility attributes as defined here:
/// https://developer.apple.com/documentation/security/ksecattraccessible?language=objc
enum KeychainAccessibility {
  /// The data in the keychain can only be accessed when the device is unlocked.
  /// Only available if a passcode is set on the device.
  /// Items with this attribute do not migrate to a new device.
  passcode,

  /// The data in the keychain item can be accessed only while the device is unlocked by the user.
  unlocked,

  /// The data in the keychain item can be accessed only while the device is unlocked by the user.
  /// Items with this attribute do not migrate to a new device.
  unlocked_this_device,

  /// The data in the keychain item cannot be accessed after a restart until the device has been unlocked once by the user.
  first_unlock,

  /// The data in the keychain item cannot be accessed after a restart until the device has been unlocked once by the user.
  /// Items with this attribute do not migrate to a new device.
  first_unlock_this_device,
}

/// Options shared by the iOS and macOS platforms.
abstract class AppleOptions {
  const AppleOptions({
    this.groupId,
    this.accountName = AppleOptions.defaultAccountName,
    this.accessibility = KeychainAccessibility.unlocked,
    this.synchronizable = false,
  });

  static const defaultAccountName = 'flutter_secure_storage_service';

  /// A key with a value that’s a string indicating the access group the item is in.
  ///
  /// (kSecAttrAccessGroup)
  final String? groupId;

  /// A key whose value is a string indicating the item's service.
  ///
  /// (kSecAttrService)
  final String? accountName;

  /// A key with a value that indicates when the keychain item is accessible.
  /// https://developer.apple.com/documentation/security/ksecattraccessible?language=swift
  /// (kSecAttrAccessible)
  final KeychainAccessibility? accessibility;

  /// A key with a value that’s a string indicating whether the item synchronizes through iCloud.
  ///
  /// (kSecAttrSynchronizable)
  final bool synchronizable;
}
