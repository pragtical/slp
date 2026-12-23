import 'dart:html';

/// Exposes the functionality common between all InputElement types.
class InputElementBase implements Element {

  /// Declared by `dart:html`. Use `InputElementBase();` on `InputElementBase`.
  InputElementBase();

  /// Declared by `dart:html`. Use `bool autofocus;` on `InputElementBase`.
  bool autofocus;

  /// Declared by `dart:html`. Use `bool checkValidity();` on `InputElementBase`.
  bool checkValidity();

  /// Declared by `dart:html`. Use `bool? disabled;` on `InputElementBase`.
  bool? disabled;

  /// Declared by `dart:html`. Use `bool? incremental;` on `InputElementBase`.
  bool? incremental;

  /// Declared by `dart:html`. Use `bool? indeterminate;` on `InputElementBase`.
  bool? indeterminate;

  /// Declared by `dart:html`. Use `List<Node>? labels;` on `InputElementBase`.
  List<Node>? labels;

  /// Declared by `dart:html`. Use `String? name;` on `InputElementBase`.
  String? name;

  /// Declared by `dart:html`. Use `void setCustomValidity(String error);` on `InputElementBase`.
  void setCustomValidity(String error);

  /// Declared by `dart:html`. Use `String validationMessage;` on `InputElementBase`.
  String validationMessage;

  /// Declared by `dart:html`. Use `ValidityState validity;` on `InputElementBase`.
  ValidityState validity;

  /// Declared by `dart:html`. Use `String? value;` on `InputElementBase`.
  String? value;

  /// Declared by `dart:html`. Use `bool willValidate;` on `InputElementBase`.
  bool willValidate;

}
