#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>

#include <exception>

#include "include/flutter_secure_storage_x_linux/flutter_secure_storage_x_linux_plugin.h"
#include "include/Secret.hpp"
#include "messages.g.h"

static SecretStorage keyring;

// Runs `body`, and converts the exceptions thrown by `keyring` to an error response.
template <typename Response, typename Body>
static Response *respond(
    Response *(*new_error)(const gchar *, const gchar *, FlValue *),
    Body body)
{
  try
  {
    return body();
  }
  catch (const std::exception &e)
  {
    return new_error("Libsecret error", e.what(), nullptr);
  }
}

static FlutterSecureStorageXLinuxSecureStorageApiWriteResponse *handle_write(
    const gchar *key, const gchar *value, gpointer user_data)
{
  return respond(
      flutter_secure_storage_x_linux_secure_storage_api_write_response_new_error,
      [&]()
      {
        keyring.addItem(key, value);
        return flutter_secure_storage_x_linux_secure_storage_api_write_response_new();
      });
}

static FlutterSecureStorageXLinuxSecureStorageApiReadResponse *handle_read(
    const gchar *key, gpointer user_data)
{
  return respond(
      flutter_secure_storage_x_linux_secure_storage_api_read_response_new_error,
      [&]()
      {
        auto str = keyring.getItem(key);
        return flutter_secure_storage_x_linux_secure_storage_api_read_response_new(
            str.empty() ? nullptr : str.c_str());
      });
}

static FlutterSecureStorageXLinuxSecureStorageApiContainsKeyResponse *handle_contains_key(
    const gchar *key, gpointer user_data)
{
  return respond(
      flutter_secure_storage_x_linux_secure_storage_api_contains_key_response_new_error,
      [&]()
      {
        auto data = keyring.readFromKeyring();
        return flutter_secure_storage_x_linux_secure_storage_api_contains_key_response_new(
            data.find(key) != data.end());
      });
}

static FlutterSecureStorageXLinuxSecureStorageApiDeleteKeyResponse *handle_delete_key(
    const gchar *key, gpointer user_data)
{
  return respond(
      flutter_secure_storage_x_linux_secure_storage_api_delete_key_response_new_error,
      [&]()
      {
        keyring.deleteItem(key);
        return flutter_secure_storage_x_linux_secure_storage_api_delete_key_response_new();
      });
}

static FlutterSecureStorageXLinuxSecureStorageApiReadAllResponse *handle_read_all(
    gpointer user_data)
{
  return respond(
      flutter_secure_storage_x_linux_secure_storage_api_read_all_response_new_error,
      [&]()
      {
        g_autoptr(FlValue) values = fl_value_new_map();
        for (const auto &each : keyring.readFromKeyring())
        {
          fl_value_set_string_take(
              values,
              each.first.c_str(),
              fl_value_new_string(each.second.c_str()));
        }
        return flutter_secure_storage_x_linux_secure_storage_api_read_all_response_new(values);
      });
}

static FlutterSecureStorageXLinuxSecureStorageApiDeleteAllResponse *handle_delete_all(
    gpointer user_data)
{
  return respond(
      flutter_secure_storage_x_linux_secure_storage_api_delete_all_response_new_error,
      [&]()
      {
        keyring.deleteKeyring();
        return flutter_secure_storage_x_linux_secure_storage_api_delete_all_response_new();
      });
}

static const FlutterSecureStorageXLinuxSecureStorageApiVTable api_vtable = {
    .write = handle_write,
    .read = handle_read,
    .contains_key = handle_contains_key,
    .delete_key = handle_delete_key,
    .read_all = handle_read_all,
    .delete_all = handle_delete_all,
};

void flutter_secure_storage_x_linux_plugin_register_with_registrar(FlPluginRegistrar *registrar)
{
  flutter_secure_storage_x_linux_secure_storage_api_set_method_handlers(
      fl_plugin_registrar_get_messenger(registrar), nullptr, &api_vtable,
      nullptr, nullptr);

  g_autofree gchar *label = g_strdup_printf("%s/FlutterSecureStorage", APPLICATION_ID);
  g_autofree gchar *account = g_strdup_printf("%s.secureStorage", APPLICATION_ID);
  keyring.setLabel(label);
  keyring.addAttribute("account", account);
}
