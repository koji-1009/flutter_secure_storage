package com.koji_1009.app.fluttersecurestorage

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.FlutterPlugin.FlutterPluginBinding
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.channels.Channel
import kotlinx.coroutines.launch
import java.security.InvalidAlgorithmParameterException
import java.security.InvalidKeyException
import java.security.NoSuchAlgorithmException
import javax.crypto.BadPaddingException
import javax.crypto.IllegalBlockSizeException
import javax.crypto.NoSuchPaddingException

class FlutterSecureStoragePlugin : AndroidSecureStorageApi, FlutterPlugin {
  private lateinit var secureStorage: FlutterSecureStorage
  private val coroutineScope = CoroutineScope(SupervisorJob() + Dispatchers.Default)

  // Handles calls one at a time in arrival order, like the serial queue on iOS.
  private val pendingCalls = Channel<suspend () -> Unit>(Channel.UNLIMITED)

  override fun onAttachedToEngine(binding: FlutterPluginBinding) {
    secureStorage = FlutterSecureStorage(
      applicationContext = binding.applicationContext,
    )
    coroutineScope.launch {
      for (call in pendingCalls) {
        call()
      }
    }
    AndroidSecureStorageApi.setUp(binding.binaryMessenger, this)
  }

  override fun onDetachedFromEngine(binding: FlutterPluginBinding) {
    AndroidSecureStorageApi.setUp(binding.binaryMessenger, null)
    coroutineScope.cancel()
    pendingCalls.close()
  }

  override fun write(
    key: String,
    value: String,
    options: AndroidOptionsMessage,
    callback: (Result<Unit>) -> Unit,
  ) = enqueue("write", options, Unit, callback) {
    secureStorage.write(key, value)
  }

  override fun read(
    key: String,
    options: AndroidOptionsMessage,
    callback: (Result<String?>) -> Unit,
  ) = enqueue("read", options, null, callback) {
    secureStorage.read(key)
  }

  override fun containsKey(
    key: String,
    options: AndroidOptionsMessage,
    callback: (Result<Boolean>) -> Unit,
  ) = enqueue("containsKey", options, false, callback) {
    secureStorage.containsKey(key)
  }

  override fun delete(
    key: String,
    options: AndroidOptionsMessage,
    callback: (Result<Unit>) -> Unit,
  ) = enqueue("delete", options, Unit, callback) {
    secureStorage.delete(key)
  }

  override fun readAll(
    options: AndroidOptionsMessage,
    callback: (Result<Map<String, String>>) -> Unit,
  ) = enqueue("readAll", options, emptyMap(), callback) {
    secureStorage.readAll()
  }

  override fun deleteAll(
    options: AndroidOptionsMessage,
    callback: (Result<Unit>) -> Unit,
  ) = enqueue("deleteAll", options, Unit, callback) {
    secureStorage.deleteAll()
  }

  private fun <T> enqueue(
    method: String,
    options: AndroidOptionsMessage,
    valueAfterReset: T,
    callback: (Result<T>) -> Unit,
    operation: suspend () -> T,
  ) {
    pendingCalls.trySend {
      callback(execute(method, options, valueAfterReset, operation))
    }
  }

  private suspend fun <T> execute(
    method: String,
    options: AndroidOptionsMessage,
    valueAfterReset: T,
    operation: suspend () -> T,
  ): Result<T> = try {
    Result.success(operation())
  } catch (exception: Throwable) {
    when (exception) {
      // The engine is detached. This is not a storage error, so never reset.
      is CancellationException -> throw exception

      is NoSuchAlgorithmException,
      is NoSuchPaddingException,
        -> failure(
        ERROR_CODE_CIPHER_ERROR,
        exception.message ?: ERROR_MESSAGE_CIPHER_UNAVAILABLE,
      )

      is InvalidKeyException,
      is InvalidAlgorithmParameterException,
      is IllegalBlockSizeException,
      is BadPaddingException,
        -> failure(
        ERROR_CODE_CIPHER_ERROR,
        exception.message ?: ERROR_MESSAGE_CIPHER_OPERATION_FAILED,
      )

      else -> if (options.resetOnError) {
        reset(method, valueAfterReset)
      } else {
        failure(
          ERROR_CODE_ERROR,
          "$method: ${exception.message}",
          exception.stackTraceToString(),
        )
      }
    }
  }

  private suspend fun <T> reset(method: String, valueAfterReset: T): Result<T> = try {
    secureStorage.deleteAll()
    Result.success(valueAfterReset)
  } catch (exception: CancellationException) {
    throw exception
  } catch (exception: Throwable) {
    failure(
      ERROR_CODE_RESET_ON_ERROR_FAILED,
      "$method: ${exception.message}",
      exception.stackTraceToString(),
    )
  }

  private fun <T> failure(code: String, message: String, details: String? = null): Result<T> =
    Result.failure(FlutterError(code, message, details))

  companion object {
    private const val ERROR_CODE_CIPHER_ERROR = "Cipher Error"
    private const val ERROR_CODE_RESET_ON_ERROR_FAILED = "Reset Failed"
    private const val ERROR_CODE_ERROR = "Exception Encountered"

    private const val ERROR_MESSAGE_CIPHER_UNAVAILABLE =
      "Cipher algorithm or padding not supported on this device"
    private const val ERROR_MESSAGE_CIPHER_OPERATION_FAILED =
      "Cipher encryption/decryption operation failed"
  }
}
