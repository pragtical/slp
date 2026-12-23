import 'dart:html';

/// A date (year, month, day) with no time zone.
///
/// Use supported to check if this is supported on the current platform.
class DateInputElement implements RangeInputElementBase {

  /// Declared by `dart:html`. Use `DateInputElement();` on `DateInputElement`.
  DateInputElement();

  /// Declared by `dart:html`. Use `bool? readOnly;` on `DateInputElement`.
  bool? readOnly;

  /// Declared by `dart:html`. Use `bool required;` on `DateInputElement`.
  bool required;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `DateTime valueAsDate;` on `DateInputElement`.
  DateTime valueAsDate;

}
