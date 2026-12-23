import 'dart:html';

/// A date consisting of a year and a month with no time zone.
///
/// Use supported to check if this is supported on the current platform.
class MonthInputElement implements RangeInputElementBase {

  /// Declared by `dart:html`. Use `MonthInputElement();` on `MonthInputElement`.
  MonthInputElement();

  /// Declared by `dart:html`. Use `bool? readOnly;` on `MonthInputElement`.
  bool? readOnly;

  /// Declared by `dart:html`. Use `bool required;` on `MonthInputElement`.
  bool required;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `DateTime valueAsDate;` on `MonthInputElement`.
  DateTime valueAsDate;

}
