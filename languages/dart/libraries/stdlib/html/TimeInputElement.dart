import 'dart:html';

/// A time (hour, minute, seconds, fractional seconds) with no time zone.
///
/// Use supported to check if this is supported on the current platform.
class TimeInputElement implements RangeInputElementBase {

  /// Declared by `dart:html`. Use `TimeInputElement();` on `TimeInputElement`.
  TimeInputElement();

  /// Declared by `dart:html`. Use `bool? readOnly;` on `TimeInputElement`.
  bool? readOnly;

  /// Declared by `dart:html`. Use `bool required;` on `TimeInputElement`.
  bool required;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `DateTime valueAsDate;` on `TimeInputElement`.
  DateTime valueAsDate;

}
