import 'dart:html';

/// Use `PaymentRequestEvent` from `dart:html` as a class type.
class PaymentRequestEvent extends ExtendableEvent {

  /// Declared by `dart:html`. Use `PaymentRequestEvent(String type, Map eventInitDict);` on `PaymentRequestEvent`.
  PaymentRequestEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `String? instrumentKey;` on `PaymentRequestEvent`.
  String? instrumentKey;

  /// Declared by `dart:html`. Use `List? methodData;` on `PaymentRequestEvent`.
  List? methodData;

  /// Declared by `dart:html`. Use `List? modifiers;` on `PaymentRequestEvent`.
  List? modifiers;

  /// Declared by `dart:html`. Use `Future<WindowClient> openWindow(String url);` on `PaymentRequestEvent`.
  Future<WindowClient> openWindow(String url);

  /// Declared by `dart:html`. Use `String? paymentRequestId;` on `PaymentRequestEvent`.
  String? paymentRequestId;

  /// Declared by `dart:html`. Use `String? paymentRequestOrigin;` on `PaymentRequestEvent`.
  String? paymentRequestOrigin;

  /// Declared by `dart:html`. Use `void respondWith(Future response);` on `PaymentRequestEvent`.
  void respondWith(Future response);

  /// Declared by `dart:html`. Use `String? topLevelOrigin;` on `PaymentRequestEvent`.
  String? topLevelOrigin;

  /// Declared by `dart:html`. Use `Object? total;` on `PaymentRequestEvent`.
  Object? total;

}
