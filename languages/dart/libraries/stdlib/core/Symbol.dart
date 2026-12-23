/// Opaque name used by mirrors, invocations and Function.apply.
class Symbol {

  /// Constructs a new Symbol representing the provided name.
  ///
  /// Symbols created from equal `name` strings are themselves equal. If the symbols are created using `const`, symbols with the same `name` strings are canonicalized and identical.
  Symbol(String name);

  /// The empty symbol.
  ///
  /// The empty symbol is the name of libraries with no library declaration, and the base-name of the unnamed constructor.
  static const Symbol empty;

  /// Returns a hash code compatible with operator==.
  ///
  /// Equal symbols have the same hash code.
  int hashCode;

  /// Symbols are equal to other symbols with an equal (`==`) name string.
  ///
  /// Symbols representing library private names also need to represent names from the same library.
  bool operator ==(Object other);

  /// The symbol corresponding to the name of the unary minus operator.
  static const Symbol unaryMinus;

}
