import 'dart:html';

/// Use `PointerEvent` from `dart:html` as a class type.
class PointerEvent extends MouseEvent {

  /// Declared by `dart:html`. Use `PointerEvent(String type, [ Map? eventInitDict ]);` on `PointerEvent`.
  PointerEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `List<PointerEvent> getCoalescedEvents();` on `PointerEvent`.
  List<PointerEvent> getCoalescedEvents();

  /// Declared by `dart:html`. Use `num? height;` on `PointerEvent`.
  num? height;

  /// Declared by `dart:html`. Use `bool? isPrimary;` on `PointerEvent`.
  bool? isPrimary;

  /// Declared by `dart:html`. Use `int? pointerId;` on `PointerEvent`.
  int? pointerId;

  /// Declared by `dart:html`. Use `String? pointerType;` on `PointerEvent`.
  String? pointerType;

  /// Declared by `dart:html`. Use `num? pressure;` on `PointerEvent`.
  num? pressure;

  /// PointerEvent used for both touch and mouse. To check if touch is supported call the property TouchEvent.supported
  bool supported;

  /// Declared by `dart:html`. Use `num? tangentialPressure;` on `PointerEvent`.
  num? tangentialPressure;

  /// Declared by `dart:html`. Use `int? tiltX;` on `PointerEvent`.
  int? tiltX;

  /// Declared by `dart:html`. Use `int? tiltY;` on `PointerEvent`.
  int? tiltY;

  /// Declared by `dart:html`. Use `int? twist;` on `PointerEvent`.
  int? twist;

  /// Declared by `dart:html`. Use `num? width;` on `PointerEvent`.
  num? width;

}
