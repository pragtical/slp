import 'dart:html';

/// Use `PaymentRequest` from `dart:html` as a class type.
class PaymentRequest extends EventTarget {

  /// Declared by `dart:html`. Use `PaymentRequest(List<Map> methodData, Map details, [ Map? options ]);` on `PaymentRequest`.
  PaymentRequest(List<Map> methodData, Map details, [ Map? options ]);

  /// Declared by `dart:html`. Use `Future abort();` on `PaymentRequest`.
  Future abort();

  /// Declared by `dart:html`. Use `Future<bool> canMakePayment();` on `PaymentRequest`.
  Future<bool> canMakePayment();

  /// Declared by `dart:html`. Use `String? id;` on `PaymentRequest`.
  String? id;

  /// Declared by `dart:html`. Use `PaymentAddress? shippingAddress;` on `PaymentRequest`.
  PaymentAddress? shippingAddress;

  /// Declared by `dart:html`. Use `String? shippingOption;` on `PaymentRequest`.
  String? shippingOption;

  /// Declared by `dart:html`. Use `String? shippingType;` on `PaymentRequest`.
  String? shippingType;

  /// Declared by `dart:html`. Use `Future<PaymentResponse> show();` on `PaymentRequest`.
  Future<PaymentResponse> show();

}
