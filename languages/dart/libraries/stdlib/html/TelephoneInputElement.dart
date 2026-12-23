import 'dart:html';

/// Represents a control for editing a telephone number.
///
/// This provides a single line of text with minimal formatting help since there is a wide variety of telephone numbers.
class TelephoneInputElement implements TextInputElementBase {

  /// Declared by `dart:html`. Use `TelephoneInputElement();` on `TelephoneInputElement`.
  TelephoneInputElement();

  /// Declared by `dart:html`. Use `Element? list;` on `TelephoneInputElement`.
  Element? list;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

}
