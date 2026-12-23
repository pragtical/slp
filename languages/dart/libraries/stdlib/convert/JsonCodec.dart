import 'dart:convert';

/// A JsonCodec encodes JSON objects to strings and decodes strings to JSON objects.
///
/// Examples:
class JsonCodec extends String {

  /// Creates a `JsonCodec` with the given reviver and encoding function.
  ///
  /// The `reviver` function is called during decoding. It is invoked once for each object or list property that has been parsed. The `key` argument is either the integer list index for a list property, the string map key for object properties, or `null` for the final result.
  JsonCodec({ Object? reviver( Object? key, Object? value )?, Object? toEncodable( dynamic )?, });

  /// Creates a `JsonCodec` with the given reviver.
  ///
  /// The `reviver` function is called once for each object or list property that has been parsed during decoding. The `key` argument is either the integer list index for a list property, the string map key for object properties, or `null` for the final result.
  JsonCodec.withReviver(dynamic reviver( Object? key, Object? value ));

  /// Parses the string and returns the resulting Json object.
  ///
  /// The optional `reviver` function is called once for each object or list property that has been parsed during decoding. The `key` argument is either the integer list index for a list property, the string map key for object properties, or `null` for the final result.
  dynamic decode(String source, { Object? reviver( Object? key, Object? value )?, });

  /// Returns the decoder of `this`, converting from `T` to `S`.
  ///
  /// It may be stateful and should not be reused.
  JsonDecoder decoder;

  /// Converts `value` to a JSON string.
  ///
  /// If value contains objects that are not directly encodable to a JSON string (a value that is not a number, boolean, string, null, list or a map with string keys), the `toEncodable` function is used to convert it to an object that must be directly encodable.
  String encode(Object? value, { Object? toEncodable( dynamic )?, });

  /// Returns the encoder from `S` to `T`.
  ///
  /// It may be stateful and should not be reused.
  JsonEncoder encoder;

}
