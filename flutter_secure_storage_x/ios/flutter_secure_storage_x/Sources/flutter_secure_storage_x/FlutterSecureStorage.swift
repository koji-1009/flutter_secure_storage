//
//  FlutterSecureStorageManager.swift
//  flutter_secure_storage
//
//  Created by Julian Steenbakker on 22/08/2022.
//

import Foundation

class FlutterSecureStorage {
  private func accessibleAttr(
    _ accessibility: KeychainAccessibilityMessage
  ) -> CFString {
    switch accessibility {
    case .passcode:
      return kSecAttrAccessibleWhenPasscodeSetThisDeviceOnly
    case .unlocked:
      return kSecAttrAccessibleWhenUnlocked
    case .unlockedThisDevice:
      return kSecAttrAccessibleWhenUnlockedThisDeviceOnly
    case .firstUnlock:
      return kSecAttrAccessibleAfterFirstUnlock
    case .firstUnlockThisDevice:
      return kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
    }
  }

  /// The query to find the items.
  ///
  /// The accessibility and synchronizable options only apply to new items, so they are not part of it.
  private func baseQuery(
    key: String?,
    options: IOSOptionsMessage
  ) -> [CFString: Any] {
    var keychainQuery: [CFString: Any] = [
      kSecClass: kSecClassGenericPassword,
      kSecAttrSynchronizable: kSecAttrSynchronizableAny,
    ]

    if let key = key {
      keychainQuery[kSecAttrAccount] = key
    }

    if let groupId = options.groupId {
      keychainQuery[kSecAttrAccessGroup] = groupId
    }

    if let accountName = options.accountName {
      keychainQuery[kSecAttrService] = accountName
    }

    return keychainQuery
  }

  internal func containsKey(key: String, options: IOSOptionsMessage) throws
    -> Bool
  {
    var keychainQuery = baseQuery(key: key, options: options)
    keychainQuery[kSecReturnData] = false

    let status = SecItemCopyMatching(keychainQuery as CFDictionary, nil)
    switch status {
    case errSecSuccess:
      return true
    case errSecItemNotFound:
      return false
    default:
      throw PigeonError(status: status)
    }
  }

  internal func readAll(options: IOSOptionsMessage) throws -> [String: String] {
    var keychainQuery = baseQuery(key: nil, options: options)
    keychainQuery[kSecReturnData] = true
    keychainQuery[kSecMatchLimit] = kSecMatchLimitAll
    keychainQuery[kSecReturnAttributes] = true

    var ref: AnyObject?
    let status = SecItemCopyMatching(keychainQuery as CFDictionary, &ref)

    if status == errSecItemNotFound {
      return [:]
    }

    guard status == errSecSuccess else {
      throw PigeonError(status: status)
    }

    guard let items = ref as? [[CFString: Any]] else {
      return [:]
    }

    var results: [String: String] = [:]
    for item in items {
      guard let key = item[kSecAttrAccount] as? String,
        let data = item[kSecValueData] as? Data,
        let value = String(data: data, encoding: .utf8)
      else {
        continue
      }
      results[key] = value
    }

    return results
  }

  internal func read(key: String, options: IOSOptionsMessage) throws -> String?
  {
    var keychainQuery = baseQuery(key: key, options: options)
    keychainQuery[kSecReturnData] = true

    var ref: AnyObject?
    let status = SecItemCopyMatching(keychainQuery as CFDictionary, &ref)

    if status == errSecItemNotFound {
      return nil
    }

    guard status == errSecSuccess else {
      throw PigeonError(status: status)
    }

    guard let data = ref as? Data else {
      return nil
    }

    return String(data: data, encoding: .utf8)
  }

  internal func deleteAll(options: IOSOptionsMessage) throws {
    try deleteItems(baseQuery(key: nil, options: options))
  }

  internal func delete(key: String, options: IOSOptionsMessage) throws {
    try deleteItems(baseQuery(key: key, options: options))
  }

  private func deleteItems(_ keychainQuery: [CFString: Any]) throws {
    let status = SecItemDelete(keychainQuery as CFDictionary)

    // Nothing to delete is not an error.
    guard status == errSecSuccess || status == errSecItemNotFound else {
      throw PigeonError(status: status)
    }
  }

  internal func write(
    key: String,
    value: String,
    options: IOSOptionsMessage
  ) throws {
    try delete(key: key, options: options)

    var createQuery = baseQuery(key: key, options: options)
    createQuery[kSecAttrSynchronizable] = options.synchronizable
    if let accessibility = options.accessibility {
      createQuery[kSecAttrAccessible] = accessibleAttr(accessibility)
    }
    createQuery[kSecValueData] = Data(value.utf8)

    let status = SecItemAdd(createQuery as CFDictionary, nil)
    guard status == errSecSuccess else {
      throw PigeonError(status: status)
    }
  }
}

extension PigeonError {
  fileprivate convenience init(status: OSStatus) {
    let message: String
    if let errMsg = SecCopyErrorMessageString(status, nil) {
      message = "Code: \(status), Message: \(errMsg)"
    } else {
      message = "Unknown security result code: \(status)"
    }

    self.init(
      code: "Unexpected security result code",
      message: message,
      details: status
    )
  }
}
