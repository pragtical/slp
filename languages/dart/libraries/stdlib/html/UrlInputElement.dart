import 'dart:html';

/// A control for editing an absolute URL.
///
/// Use supported to check if this is supported on the current platform.
class UrlInputElement implements TextInputElementBase {

  /// Declared by `dart:html`. Use `UrlInputElement();` on `UrlInputElement`.
  UrlInputElement();

  /// Declared by `dart:html`. Use `Element? list;` on `UrlInputElement`.
  Element? list;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

}
