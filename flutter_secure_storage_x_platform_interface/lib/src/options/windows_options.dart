/// Specific options for Windows platform.
///
/// * If `useBackwardCompatibility` is set to `true`, trying to read from values
///   which were written by previous versions. In addition, when reading or
///   writing from previpus version's storage, read values will be migrated to
///   new storage automatically. This may introduces some performance hit and
///   might cause error for some kinds of keys.
///   Default is `false`.
///   You must set this value to `false` if you could use:
///   * Keys containing `"`, `<`, `>`, `|`, `:`, `*`, `?`, `/`, `\`,
///     or any of ASCII control charactors.
///   * Keys containing `/../`, `\..\`, or their combinations.
///   * Long key string (precise size is depends on your app's product name,
///     company name, and account name who executes your app).
///
/// You can migrate all old data with this options as following:
/// ```dart
/// await FlutterSecureStorage().readAll(
///   wOptions: const WindowsOptions(useBackwardCompatibility: true),
/// );
/// ```
class WindowsOptions {
  const WindowsOptions({this.useBackwardCompatibility = false});

  static const WindowsOptions defaultOptions = WindowsOptions();

  /// Whether to also read the storage written by previous versions.
  final bool useBackwardCompatibility;

  WindowsOptions copyWith({bool? useBackwardCompatibility}) => WindowsOptions(
    useBackwardCompatibility:
        useBackwardCompatibility ?? this.useBackwardCompatibility,
  );
}
