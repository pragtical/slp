import 'dart:html';

/// Similar to TextInputElement, but on platforms where search is styled differently this will get the search style.
///
/// Use supported to check if this is supported on the current platform.
class SearchInputElement implements TextInputElementBase {

  /// Declared by `dart:html`. Use `SearchInputElement();` on `SearchInputElement`.
  SearchInputElement();

  /// Declared by `dart:html`. Use `String? dirName;` on `SearchInputElement`.
  String? dirName;

  /// Declared by `dart:html`. Use `Element? list;` on `SearchInputElement`.
  Element? list;

  /// Returns true if this input type is supported on the current platform.
  bool supported;

}
