import 'dart:js_interop';

/// General-purpose JavaScript operators.
///
/// Indexing operators (`[]`, `[]=`) should be declared through operator overloading instead like:
extension JSAnyOperatorExtension {

  /// The result of ``this` + `any`` in JavaScript.
  JSAny add(JSAny? any);

  /// The result of ``this` && `any`` in JavaScript.
  JSAny? and(JSAny? any);

  /// The result of ``this` / `any`` in JavaScript.
  JSAny divide(JSAny? any);

  /// The result of ``this` == `any`` in JavaScript.
  JSBoolean equals(JSAny? any);

  /// The result of ``this` ** `any`` in JavaScript.
  JSAny exponentiate(JSAny? any);

  /// The result of ``this` > `any`` in JavaScript.
  JSBoolean greaterThan(JSAny? any);

  /// The result of ``this` >= `any`` in JavaScript.
  JSBoolean greaterThanOrEqualTo(JSAny? any);

  /// The result of `!!`this`` in JavaScript.
  JSBoolean isTruthy;

  /// The result of ``this` < `any`` in JavaScript.
  JSBoolean lessThan(JSAny? any);

  /// The result of ``this` <= `any`` in JavaScript.
  JSBoolean lessThanOrEqualTo(JSAny? any);

  /// The result of ``this` % `any`` in JavaScript.
  JSAny modulo(JSAny? any);

  /// The result of ``this` * `any`` in JavaScript.
  JSAny multiply(JSAny? any);

  /// The result of `!`this`` in JavaScript.
  JSBoolean not;

  /// The result of ``this` != `any`` in JavaScript.
  JSBoolean notEquals(JSAny? any);

  /// The result of ``this` || `any`` in JavaScript.
  JSAny? or(JSAny? any);

  /// The result of ``this` === `any`` in JavaScript.
  JSBoolean strictEquals(JSAny? any);

  /// The result of ``this` !== `any`` in JavaScript.
  JSBoolean strictNotEquals(JSAny? any);

  /// The result of ``this` - `any`` in JavaScript.
  JSAny subtract(JSAny? any);

  /// The result of ``this` >>> `any`` in JavaScript.
  JSNumber unsignedRightShift(JSAny? any);

}
