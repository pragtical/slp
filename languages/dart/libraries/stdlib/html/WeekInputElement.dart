import 'dart:html';

/// A date consisting of a week-year number and a week number with no time zone.
///
/// Use supported to check if this is supported on the current platform.
class WeekInputElement implements RangeInputElementBase {

  /// Declared by `dart:html`. Use `WeekInputElement();` on `WeekInputElement`.
  WeekInputElement();

  /// Declared by `dart:html`. Use `bool? readOnly;` on `WeekInputElement`.
  bool? readOnly;

  /// Declared by `dart:html`. Use `bool required;` on `WeekInputElement`.
  bool required;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `DateTime valueAsDate;` on `WeekInputElement`.
  DateTime valueAsDate;

}
