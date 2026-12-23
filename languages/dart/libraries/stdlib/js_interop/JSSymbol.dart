import 'dart:js_interop';

/// A JavaScript `Symbol`.
extension type JSSymbol {

  /// Creates a new, unique JavaScript `Symbol`.
  ///
  /// If `description` is provided, it's used for debugging but not to access the symbol itself.
  JSSymbol([ String? description ]);

  /// See `Symbol.asyncIterator`.
  JSSymbol asyncIterator;

  /// A string containing the description of the symbol, as passed to JSSymbol.new.
  String description;

  /// Searches for an existing symbol in a runtime-wide symbol registry with the given key and returns it if found.
  ///
  /// Otherwise, creates a new symbol with this key, adds it to the global registry, and returns it.
  static JSSymbol forKey(String key);

  /// See `Symbol.hasInstance`.
  JSSymbol hasInstance;

  /// See `Symbol.isConcatSpreadable`.
  JSSymbol isConcatSpreadable;

  /// See `Symbol.iterator`.
  JSSymbol iterator;

  /// Returns the shared symbol key from the global symbol registry for this symbol (as registered with forKey), if this symbol was created with JSSymbol.forKey.
  String? key;

  /// See `Symbol.match`.
  JSSymbol match;

  /// See `Symbol.matchAll`.
  JSSymbol matchAll;

  /// See `Symbol.replace`.
  JSSymbol replace;

  /// See `Symbol.search`.
  JSSymbol search;

  /// See `Symbol.species`.
  JSSymbol species;

  /// See `Symbol.split`.
  JSSymbol split;

  /// See `Symbol.toPrimitive`.
  JSSymbol toPrimitive;

  /// See `Symbol.toStringTag`.
  JSSymbol toStringTag;

  /// See `Symbol.unscopables`.
  JSSymbol unscopables;

}
