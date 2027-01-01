//
//  FlutterSecureStoragePlugin.swift
//  flutter_secure_storage_macos
//
//  Created by Julian Steenbakker on 09/12/2022.
//

import FlutterMacOS

public class FlutterSecureStoragePlugin: NSObject, FlutterPlugin,
  MacOsSecureStorageApi
{
  private let flutterSecureStorageManager: FlutterSecureStorage =
    FlutterSecureStorage()
  private let serialQueue = DispatchQueue(
    label: "plugins.koji-1009.com/flutter_secure_storage_queue"
  )

  public static func register(with registrar: FlutterPluginRegistrar) {
    MacOsSecureStorageApiSetup.setUp(
      binaryMessenger: registrar.messenger,
      api: FlutterSecureStoragePlugin()
    )
  }

  func write(
    key: String,
    value: String,
    options: MacOsOptionsMessage,
    completion: @escaping (Result<Void, Error>) -> Void
  ) {
    perform(completion) {
      try self.flutterSecureStorageManager.write(
        key: key,
        value: value,
        options: options
      )
    }
  }

  func read(
    key: String,
    options: MacOsOptionsMessage,
    completion: @escaping (Result<String?, Error>) -> Void
  ) {
    perform(completion) {
      try self.flutterSecureStorageManager.read(key: key, options: options)
    }
  }

  func containsKey(
    key: String,
    options: MacOsOptionsMessage,
    completion: @escaping (Result<Bool, Error>) -> Void
  ) {
    perform(completion) {
      try self.flutterSecureStorageManager.containsKey(
        key: key,
        options: options
      )
    }
  }

  func delete(
    key: String,
    options: MacOsOptionsMessage,
    completion: @escaping (Result<Void, Error>) -> Void
  ) {
    perform(completion) {
      try self.flutterSecureStorageManager.delete(key: key, options: options)
    }
  }

  func readAll(
    options: MacOsOptionsMessage,
    completion: @escaping (Result<[String: String], Error>) -> Void
  ) {
    perform(completion) {
      try self.flutterSecureStorageManager.readAll(options: options)
    }
  }

  func deleteAll(
    options: MacOsOptionsMessage,
    completion: @escaping (Result<Void, Error>) -> Void
  ) {
    perform(completion) {
      try self.flutterSecureStorageManager.deleteAll(options: options)
    }
  }

  // Called on the main thread, as NSApplication requires.
  func isProtectedDataAvailable() throws -> Bool {
    if #available(macOS 12.0, *) {
      return NSApplication.shared.isProtectedDataAvailable
    } else {
      return true
    }
  }

  /// Runs the operations one at a time in arrival order, and replies on the main thread.
  private func perform<T>(
    _ completion: @escaping (Result<T, Error>) -> Void,
    _ operation: @escaping () throws -> T
  ) {
    serialQueue.async {
      let result: Result<T, Error>
      do {
        result = .success(try operation())
      } catch let error as OSSecError {
        result = .failure(error.toPigeonError())
      } catch {
        result = .failure(error)
      }

      DispatchQueue.main.async {
        completion(result)
      }
    }
  }
}

extension OSSecError {
  fileprivate func toPigeonError() -> PigeonError {
    let message: String
    if let errMsg = SecCopyErrorMessageString(status, nil) {
      message = "Code: \(status), Message: \(errMsg)"
    } else {
      message = "Unknown security result code: \(status)"
    }

    return PigeonError(
      code: "Unexpected security result code",
      message: message,
      details: status
    )
  }
}
