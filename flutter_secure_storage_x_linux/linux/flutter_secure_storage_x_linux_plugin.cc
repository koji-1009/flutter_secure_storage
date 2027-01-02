#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>

#include <exception>

#include "include/flutter_secure_storage_x_linux/flutter_secure_storage_x_linux_plugin.h"
#include "include/Secret.hpp"
#include "messages.g.h"

#define FLUTTER_SECURE_STORAGE_X_LINUX_PLUGIN(obj)                                     \
  (G_TYPE_CHECK_INSTANCE_CAST((obj), flutter_secure_storage_x_linux_plugin_get_type(), \
                              FlutterSecureStorageXLinuxPlugin))

struct _FlutterSecureStorageXLinuxPlugin
{
  GObject parent_instance;
};

G_DEFINE_TYPE(FlutterSecureStorageXLinuxPlugin, flutter_secure_storage_x_linux_plugin, g_object_get_type())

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

static void flutter_secure_storage_x_linux_plugin_dispose(GObject *object)
{
  G_OBJECT_CLASS(flutter_secure_storage_x_linux_plugin_parent_class)->dispose(object);
}

static void flutter_secure_storage_x_linux_plugin_class_init(FlutterSecureStorageXLinuxPluginClass *klass)
{
  G_OBJECT_CLASS(klass)->dispose = flutter_secure_storage_x_linux_plugin_dispose;
}

static void flutter_secure_storage_x_linux_plugin_init(FlutterSecureStorageXLinuxPlugin *self) {}

void flutter_secure_storage_x_linux_plugin_register_with_registrar(FlPluginRegistrar *registrar)
{
  FlutterSecureStorageXLinuxPlugin *plugin = FLUTTER_SECURE_STORAGE_X_LINUX_PLUGIN(
      g_object_new(flutter_secure_storage_x_linux_plugin_get_type(), nullptr));

  flutter_secure_storage_x_linux_secure_storage_api_set_method_handlers(
      fl_plugin_registrar_get_messenger(registrar), nullptr, &api_vtable,
      g_object_ref(plugin), g_object_unref);

  g_autofree gchar *label = g_strdup_printf("%s/FlutterSecureStorage", APPLICATION_ID);
  g_autofree gchar *account = g_strdup_printf("%s.secureStorage", APPLICATION_ID);
  keyring.setLabel(label);
  keyring.addAttribute("account", account);

  g_object_unref(plugin);
}
