import 'dart:html';

/// Base interface for all inputs which involve text editing.
class TextInputElementBase implements InputElementBase {

  /// Declared by `dart:html`. Use `TextInputElementBase();` on `TextInputElementBase`.
  TextInputElementBase();

  /// Declared by `dart:html`. Use `String autocomplete;` on `TextInputElementBase`.
  String autocomplete;

  /// Declared by `dart:html`. Use `int? maxLength;` on `TextInputElementBase`.
  int? maxLength;

  /// Declared by `dart:html`. Use `String pattern;` on `TextInputElementBase`.
  String pattern;

  /// Declared by `dart:html`. Use `String placeholder;` on `TextInputElementBase`.
  String placeholder;

  /// Declared by `dart:html`. Use `bool? readOnly;` on `TextInputElementBase`.
  bool? readOnly;

  /// Declared by `dart:html`. Use `bool required;` on `TextInputElementBase`.
  bool required;

  /// Declared by `dart:html`. Use `void select();` on `TextInputElementBase`.
  void select();

  /// Declared by `dart:html`. Use `String? selectionDirection;` on `TextInputElementBase`.
  String? selectionDirection;

  /// Declared by `dart:html`. Use `int? selectionEnd;` on `TextInputElementBase`.
  int? selectionEnd;

  /// Declared by `dart:html`. Use `int? selectionStart;` on `TextInputElementBase`.
  int? selectionStart;

  /// Declared by `dart:html`. Use `void setSelectionRange(int start, int end, [ String? direction ]);` on `TextInputElementBase`.
  void setSelectionRange(int start, int end, [ String? direction ]);

  /// Declared by `dart:html`. Use `int? size;` on `TextInputElementBase`.
  int? size;

}
