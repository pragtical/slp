import 'dart:html';

/// A date and time (year, month, day, hour, minute, second, fraction of a second) with no time zone.
///
/// Use supported to check if this is supported on the current platform.
class LocalDateTimeInputElement implements RangeInputElementBase {

  /// Declared by `dart:html`. Use `LocalDateTimeInputElement();` on `LocalDateTimeInputElement`.
  LocalDateTimeInputElement();

  /// Declared by `dart:html`. Use `bool? readOnly;` on `LocalDateTimeInputElement`.
  bool? readOnly;

  /// Declared by `dart:html`. Use `bool required;` on `LocalDateTimeInputElement`.
  bool required;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

}
