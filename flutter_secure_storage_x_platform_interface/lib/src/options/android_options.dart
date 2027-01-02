/// Specific options for Android platform.
class AndroidOptions {
  const AndroidOptions({this.resetOnError = false});

  /// When an error is detected, automatically reset all data. This will prevent
  /// fatal errors regarding an unknown key however keep in mind that it will
  /// PERMANENTLY erase the data when an error occurs.
  ///
  /// Defaults to false.
  final bool resetOnError;

  static const AndroidOptions defaultOptions = AndroidOptions();

  AndroidOptions copyWith({bool? resetOnError}) =>
      AndroidOptions(resetOnError: resetOnError ?? this.resetOnError);
}
