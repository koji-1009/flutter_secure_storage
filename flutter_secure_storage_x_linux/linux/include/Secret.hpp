#include <flutter_linux/flutter_linux.h>
#include <libsecret/secret.h>

#include <cstring>
#include <map>
#include <memory>
#include <stdexcept>
#include <string>

#include "FHashTable.hpp"

#define secret_autofree _GLIB_CLEANUP(secret_cleanup_free)
static inline void secret_cleanup_free(gchar **p) { secret_password_free(*p); }

class SecretStorage
{
  FHashTable m_attributes;
  std::string label;
  // Empty until resolveSchemaName is called.
  std::string schema_name;

public:
  void setLabel(const char *label) { this->label = label; }

  void addAttribute(const char *key, const char *value)
  {
    m_attributes.insert(key, value);
  }

  bool addItem(const char *key, const char *value)
  {
    auto root = readFromKeyring();
    root[key] = value;
    return storeToKeyring(root);
  }

  std::string getItem(const char *key)
  {
    auto root = readFromKeyring();
    if (root.find(key) == root.end())
    {
      return "";
    }

    return root[key];
  }

  void deleteItem(const char *key)
  {
    auto root = readFromKeyring();
    if (root.empty())
    {
      return;
    }

    root.erase(key);
    storeToKeyring(root);
  }

  bool deleteKeyring()
  {
    warmupKeyring();
    return storeToKeyring({});
  }

  bool storeToKeyring(const std::map<std::string, std::string> &value)
  {
    g_autoptr(FlValue) json = fl_value_new_map();
    for (const auto &pair : value)
    {
      fl_value_set_string_take(json, pair.first.c_str(),
                               fl_value_new_string(pair.second.c_str()));
    }

    g_autoptr(FlJsonMessageCodec) codec = fl_json_message_codec_new();
    g_autoptr(GError) encode_err = nullptr;
    g_autofree gchar *output = fl_json_message_codec_encode(codec, json, &encode_err);
    if (output == nullptr)
    {
      throw std::runtime_error(std::string("storeToKeyring: ") + encode_err->message);
    }

    resolveSchemaName();
    const SecretSchema schema = createSchema(schema_name.c_str(), SECRET_SCHEMA_NONE);
    g_autoptr(GError) err = nullptr;

    bool result = secret_password_storev_sync(
        &schema, m_attributes.getGHashTable(), nullptr, label.c_str(),
        output, nullptr, &err);

    if (err)
    {
      throw std::runtime_error("storeToKeyring: " + std::string(err->message));
    }

    return result;
  }

  std::map<std::string, std::string> readFromKeyring()
  {
    warmupKeyring();

    resolveSchemaName();

    std::map<std::string, std::string> value;
    secret_autofree gchar *result = lookup(schema_name.c_str(), SECRET_SCHEMA_NONE);
    if (result != NULL && strcmp(result, "") != 0)
    {
      g_autoptr(FlJsonMessageCodec) codec = fl_json_message_codec_new();
      g_autoptr(GError) decode_err = nullptr;
      g_autoptr(FlValue) json = fl_json_message_codec_decode(codec, result, &decode_err);
      if (json == nullptr)
      {
        throw std::runtime_error(std::string("readFromKeyring: ") + decode_err->message);
      }

      // Older versions stored "null" after deleteAll.
      if (fl_value_get_type(json) == FL_VALUE_TYPE_NULL)
      {
        return value;
      }
      if (fl_value_get_type(json) != FL_VALUE_TYPE_MAP)
      {
        throw std::runtime_error("readFromKeyring: Stored data is not a JSON object");
      }

      for (size_t i = 0; i < fl_value_get_length(json); i++)
      {
        FlValue *k = fl_value_get_map_key(json, i);
        FlValue *v = fl_value_get_map_value(json, i);
        if (fl_value_get_type(k) != FL_VALUE_TYPE_STRING ||
            fl_value_get_type(v) != FL_VALUE_TYPE_STRING)
        {
          throw std::runtime_error("readFromKeyring: Stored value is not a string");
        }
        value[fl_value_get_string(k)] = fl_value_get_string(v);
      }
    }
    return value;
  }

private:
  static SecretSchema createSchema(const char *name, SecretSchemaFlags flags)
  {
    return {name, flags, {{"account", SECRET_SCHEMA_ATTRIBUTE_STRING}}};
  }

  gchar *lookup(const char *name, SecretSchemaFlags flags)
  {
    const SecretSchema schema = createSchema(name, flags);
    g_autoptr(GError) err = nullptr;
    gchar *result = secret_password_lookupv_sync(
        &schema, m_attributes.getGHashTable(), nullptr, &err);
    if (err)
    {
      throw std::runtime_error(std::string("lookup: ") + err->message);
    }
    return result;
  }

  // v15 and earlier passed a dangling pointer as the schema name, so the name of an existing item
  // depends on the build that wrote it. Such an item keeps its name, so that it is updated in place
  // and the stored data does not need a migration.
  //
  // Must be called after warmupKeyring.
  void resolveSchemaName()
  {
    if (!schema_name.empty())
    {
      return;
    }

    const char *default_name = "com.koji_1009.flutter_secure_storage_x";
    // The file backend of libsecret ignores the name, so it does not get past these lookups.
    secret_autofree gchar *current = lookup(default_name, SECRET_SCHEMA_NONE);
    secret_autofree gchar *any =
        current == nullptr ? lookup(default_name, SECRET_SCHEMA_DONT_MATCH_NAME) : nullptr;
    if (any == nullptr)
    {
      schema_name = default_name;
      return;
    }

    const SecretSchema schema = createSchema(default_name, SECRET_SCHEMA_DONT_MATCH_NAME);
    g_autoptr(GError) err = nullptr;
    g_autolist(GObject) items = secret_service_search_sync(
        nullptr, &schema, m_attributes.getGHashTable(), SECRET_SEARCH_ALL, nullptr, &err);
    if (err)
    {
      throw std::runtime_error(std::string("resolveSchemaName: ") + err->message);
    }

    // Different builds may have written different items. The newest one has the current data.
    std::string newest_name;
    guint64 newest_modified = 0;
    for (GList *each = items; each != nullptr; each = each->next)
    {
      SecretItem *item = SECRET_ITEM(each->data);
      g_autoptr(GHashTable) attributes = secret_item_get_attributes(item);
      const auto *name = static_cast<const gchar *>(g_hash_table_lookup(attributes, "xdg:schema"));
      const guint64 modified = secret_item_get_modified(item);
      if (name != nullptr && name[0] != '\0' &&
          (newest_name.empty() || modified > newest_modified))
      {
        newest_name = name;
        newest_modified = modified;
      }
    }
    if (newest_name.empty())
    {
      throw std::runtime_error("resolveSchemaName: Stored item does not have a schema name");
    }
    schema_name = newest_name;
  }

  // Search with schemas fails in cold keyrings.
  // https://gitlab.gnome.org/GNOME/gnome-keyring/-/issues/89
  //
  // Note that we're not using the workaround mentioned in the above issue. Instead, we're using
  // a workaround as implemented in http://crbug.com/660005. Reason being that with the lookup
  // approach we can't distinguish whether the keyring was actually unlocked or whether the user
  // cancelled the password prompt.
  void warmupKeyring()
  {
    g_autoptr(GError) err = nullptr;

    FHashTable attributes;
    attributes.insert("explanation", "Because of quirks in the gnome libsecret API, "
                                     "flutter_secret_storage needs to store a dummy entry to guarantee that "
                                     "this keyring was properly unlocked. More details at http://crbug.com/660005.");

    const gchar *dummy_label = "FlutterSecureStorage Control";

    // Store a dummy entry without a schema.
    bool success = secret_password_storev_sync(
        NULL, attributes.getGHashTable(), nullptr, dummy_label,
        "The meaning of life", nullptr, &err);

    if (err)
    {
      throw std::runtime_error(std::string("warmupKeyring: ") + err->message);
    }

    if (!success)
    {
      throw std::runtime_error("warmupKeyring: Failed to unlock the keyring");
    }
  }
};
