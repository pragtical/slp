import 'dart:html';

/// An e-mail address or list of e-mail addresses.
///
/// Use supported to check if this is supported on the current platform.
class EmailInputElement implements TextInputElementBase {

  /// Declared by `dart:html`. Use `EmailInputElement();` on `EmailInputElement`.
  EmailInputElement();

  /// Declared by `dart:html`. Use `String autocomplete;` on `EmailInputElement`.
  String autocomplete;

  /// Declared by `dart:html`. Use `bool autofocus;` on `EmailInputElement`.
  bool autofocus;

  /// Declared by `dart:html`. Use `Element? list;` on `EmailInputElement`.
  Element? list;

  /// Declared by `dart:html`. Use `int? maxLength;` on `EmailInputElement`.
  int? maxLength;

  /// Declared by `dart:html`. Use `bool? multiple;` on `EmailInputElement`.
  bool? multiple;

  /// Declared by `dart:html`. Use `String pattern;` on `EmailInputElement`.
  String pattern;

  /// Declared by `dart:html`. Use `String placeholder;` on `EmailInputElement`.
  String placeholder;

  /// Declared by `dart:html`. Use `bool? readOnly;` on `EmailInputElement`.
  bool? readOnly;

  /// Declared by `dart:html`. Use `bool required;` on `EmailInputElement`.
  bool required;

  /// Declared by `dart:html`. Use `int? size;` on `EmailInputElement`.
  int? size;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

}
