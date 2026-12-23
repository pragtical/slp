import 'dart:html';

/// Similar to NumberInputElement but the browser may provide more optimal styling (such as a slider control).
///
/// Use supported to check if this is supported on the current platform.
class RangeInputElement implements RangeInputElementBase {

  /// Declared by `dart:html`. Use `RangeInputElement();` on `RangeInputElement`.
  RangeInputElement();

  /// Returns true if this input type is supported on the current platform.
  bool supported;

}
