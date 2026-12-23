import 'dart:html';

/// Use `CanMakePaymentEvent` from `dart:html` as a class type.
class CanMakePaymentEvent extends ExtendableEvent {

  /// Declared by `dart:html`. Use `CanMakePaymentEvent(String type, Map eventInitDict);` on `CanMakePaymentEvent`.
  CanMakePaymentEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `List? methodData;` on `CanMakePaymentEvent`.
  List? methodData;

  /// Declared by `dart:html`. Use `List? modifiers;` on `CanMakePaymentEvent`.
  List? modifiers;

  /// Declared by `dart:html`. Use `String? paymentRequestOrigin;` on `CanMakePaymentEvent`.
  String? paymentRequestOrigin;

  /// Declared by `dart:html`. Use `void respondWith(Future canMakePaymentResponse);` on `CanMakePaymentEvent`.
  void respondWith(Future canMakePaymentResponse);

  /// Declared by `dart:html`. Use `String? topLevelOrigin;` on `CanMakePaymentEvent`.
  String? topLevelOrigin;

}
