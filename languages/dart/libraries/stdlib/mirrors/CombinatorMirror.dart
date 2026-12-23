import 'dart:mirrors';

/// A mirror on a show/hide combinator declared on a library dependency.
class CombinatorMirror implements Mirror {

  /// Declared by `dart:mirrors`. Use `CombinatorMirror();` on `CombinatorMirror`.
  CombinatorMirror();

  /// The list of identifiers on the combinator.
  List<Symbol> identifiers;

  /// Is `true` if this is a 'hide' combinator.
  bool isHide;

  /// Is `true` if this is a 'show' combinator.
  bool isShow;

}
