import 'dart:html';

/// Use `ScrollState` from `dart:html` as a class type.
class ScrollState {

  /// Declared by `dart:html`. Use `ScrollState([ Map? scrollStateInit ]);` on `ScrollState`.
  ScrollState([ Map? scrollStateInit ]);

  /// Declared by `dart:html`. Use `void consumeDelta(num x, num y);` on `ScrollState`.
  void consumeDelta(num x, num y);

  /// Declared by `dart:html`. Use `num? deltaGranularity;` on `ScrollState`.
  num? deltaGranularity;

  /// Declared by `dart:html`. Use `num? deltaX;` on `ScrollState`.
  num? deltaX;

  /// Declared by `dart:html`. Use `num? deltaY;` on `ScrollState`.
  num? deltaY;

  /// Declared by `dart:html`. Use `void distributeToScrollChainDescendant();` on `ScrollState`.
  void distributeToScrollChainDescendant();

  /// Declared by `dart:html`. Use `bool? fromUserInput;` on `ScrollState`.
  bool? fromUserInput;

  /// Declared by `dart:html`. Use `bool? inInertialPhase;` on `ScrollState`.
  bool? inInertialPhase;

  /// Declared by `dart:html`. Use `bool? isBeginning;` on `ScrollState`.
  bool? isBeginning;

  /// Declared by `dart:html`. Use `bool? isDirectManipulation;` on `ScrollState`.
  bool? isDirectManipulation;

  /// Declared by `dart:html`. Use `bool? isEnding;` on `ScrollState`.
  bool? isEnding;

  /// Declared by `dart:html`. Use `int? positionX;` on `ScrollState`.
  int? positionX;

  /// Declared by `dart:html`. Use `int? positionY;` on `ScrollState`.
  int? positionY;

  /// Declared by `dart:html`. Use `num? velocityX;` on `ScrollState`.
  num? velocityX;

  /// Declared by `dart:html`. Use `num? velocityY;` on `ScrollState`.
  num? velocityY;

}
