import 'dart:convert';

/// This class parses JSON strings and builds the corresponding objects.
///
/// A JSON input must be the JSON encoding of a single JSON value, which can be a list or map containing other values.
class JsonDecoder {

  /// Constructs a new JsonDecoder.
  ///
  /// The `reviver` may be `null`.
  JsonDecoder([ Object? reviver( Object? key, Object? value )? ]);

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<Object?> bind(Stream<String> stream);

  /// Converts the given JSON-string `input` to its corresponding object.
  ///
  /// Parsed JSON values are of the types num, String, bool, Null, Lists of parsed JSON values or Maps from String to parsed JSON values.
  dynamic convert(String input);

  /// Starts a conversion from a chunked JSON string to its corresponding object.
  ///
  /// The output `sink` receives exactly one decoded element through `add`.
  StringConversionSink startChunkedConversion(Sink<Object?> sink);

}
