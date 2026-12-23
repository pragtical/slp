import 'dart:html';

/// Use `AbortPaymentEvent` from `dart:html` as a class type.
class AbortPaymentEvent extends ExtendableEvent {

  /// Declared by `dart:html`. Use `AbortPaymentEvent(String type, Map eventInitDict);` on `AbortPaymentEvent`.
  AbortPaymentEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `void respondWith(Future paymentAbortedResponse);` on `AbortPaymentEvent`.
  void respondWith(Future paymentAbortedResponse);

}
