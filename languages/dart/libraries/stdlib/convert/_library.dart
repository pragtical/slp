/// Encoders and decoders for converting between different data representations, including JSON and UTF-8.
///
/// In addition to converters for common data representations, this library provides support for implementing converters in a way which makes them easy to chain and to use with streams.
library convert;

import 'dart:convert';

/// This class provides a base-class for converters that need to accept byte inputs.
typedef ByteConversionSinkBase = ByteConversionSink;

/// This class provides a base-class for converters that need to accept String inputs.
typedef StringConversionSinkBase = StringConversionSink;

/// This class provides a mixin for converters that need to accept String inputs.
typedef StringConversionSinkMixin = StringConversionSink;

/// An instance of the default implementation of the AsciiCodec.
///
/// This instance provides a convenient access to the most common ASCII use cases.
const AsciiCodec ascii;

/// A base64 encoder and decoder.
///
/// It encodes using the default base64 alphabet, decodes using both the base64 and base64url alphabets, does not allow invalid characters and requires padding.
const Base64Codec base64;

/// Decodes base64 or base64url encoded bytes.
///
/// Shorthand for `base64.decode(bytes)`. Useful if a local variable shadows the global base64 constant.
Uint8List base64Decode(String source);

/// Encodes `bytes` using base64 encoding.
///
/// Shorthand for `base64.encode(bytes)`. Useful if a local variable shadows the global base64 constant.
String base64Encode(List<int> bytes);

/// A base64url encoder and decoder.
///
/// It encodes and decodes using the base64url alphabet, decodes using both the base64 and base64url alphabets, does not allow invalid characters and requires padding.
const Base64Codec base64Url;

/// Encodes `bytes` using base64url encoding.
///
/// Shorthand for `base64url.encode(bytes)`.
String base64UrlEncode(List<int> bytes);

/// A `String` converter that converts characters to HTML entities.
///
/// This is intended to sanitize text before inserting the text into an HTML document. Characters that are meaningful in HTML are converted to HTML entities (like `&amp;` for `&`).
const HtmlEscape htmlEscape;

/// An instance of the default implementation of the JsonCodec.
///
/// This instance provides a convenient access to the most common JSON use cases.
const JsonCodec json;

/// Parses the string and returns the resulting Json object.
///
/// The optional `reviver` function is called once for each object or list property that has been parsed during decoding. The `key` argument is either the integer list index for a list property, the string map key for object properties, or `null` for the final result.
dynamic jsonDecode(String source, { Object? reviver( Object? key, Object? value )?, });

/// Converts `object` to a JSON string.
///
/// If value contains objects that are not directly encodable to a JSON string (a value that is not a number, boolean, string, null, list or a map with string keys), the `toEncodable` function is used to convert it to an object that must be directly encodable.
String jsonEncode(Object? object, { Object? toEncodable( Object? nonEncodable )?, });

/// An instance of the default implementation of the Latin1Codec.
///
/// This instance provides a convenient access to the most common ISO Latin 1 use cases.
const Latin1Codec latin1;

/// The Unicode Byte Order Marker (BOM) character `U+FEFF`.
const int unicodeBomCharacterRune;

/// The Unicode Replacement character `U+FFFD` (�).
const int unicodeReplacementCharacterRune;

/// An instance of the default implementation of the Utf8Codec.
///
/// This instance provides a convenient access to the most common UTF-8 use cases.
const Utf8Codec utf8;
