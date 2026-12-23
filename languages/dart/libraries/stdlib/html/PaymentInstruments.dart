import 'dart:html';

/// Use `PaymentInstruments` from `dart:html` as a class type.
class PaymentInstruments {

  /// Declared by `dart:html`. Use `Future clear();` on `PaymentInstruments`.
  Future clear();

  /// Declared by `dart:html`. Use `Future<bool> delete(String instrumentKey);` on `PaymentInstruments`.
  Future<bool> delete(String instrumentKey);

  /// Declared by `dart:html`. Use `Future<Map<String, dynamic>?> get(String instrumentKey);` on `PaymentInstruments`.
  Future<Map<String, dynamic>?> get(String instrumentKey);

  /// Declared by `dart:html`. Use `Future has(String instrumentKey);` on `PaymentInstruments`.
  Future has(String instrumentKey);

  /// Declared by `dart:html`. Use `Future<List> keys();` on `PaymentInstruments`.
  Future<List> keys();

  /// Declared by `dart:html`. Use `Future set(String instrumentKey, Map details);` on `PaymentInstruments`.
  Future set(String instrumentKey, Map details);

}
