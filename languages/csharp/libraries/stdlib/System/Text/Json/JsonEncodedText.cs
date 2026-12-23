using System.Text.Json;

/// <summary>Provides methods to transform UTF-8 or UTF-16 encoded text into a form that is suitable for JSON.</summary>
public struct JsonEncodedText {

  /// <summary>Gets the UTF-8 encoded representation of the pre-encoded JSON text.</summary>
  /// <returns>The UTF-8 encoded representation of the pre-encoded JSON text.</returns>
  public ReadOnlySpan<byte> EncodedUtf8Bytes { get; }

  /// <summary>Gets the UTF-16 encoded representation of the pre-encoded JSON text as a `System.String`.</summary>
  public string Value { get; }

  /// <summary>Encodes a UTF-8 text value as a JSON string.</summary>
  /// <param name="utf8Value">The UTF-8 encoded text to convert to JSON encoded text.</param>
  /// <param name="encoder">The encoder to use when escaping the string, or `null` to use the default encoder.</param>
  /// <exception cref="T:System.ArgumentException">`utf8Value` is too large. -or- `utf8Value` contains invalid UTF-8 bytes.</exception>
  /// <returns>The encoded JSON text.</returns>
  public static JsonEncodedText Encode(ReadOnlySpan<byte> utf8Value, JavaScriptEncoder encoder = default);

  /// <summary>Encodes a specified text value as a JSON string.</summary>
  /// <param name="value">The value to convert to JSON encoded text.</param>
  /// <param name="encoder">The encoder to use when escaping the string, or `null` to use the default encoder.</param>
  /// <exception cref="T:System.ArgumentException">`value` is too large. -or- `value` contains invalid UTF-16 characters.</exception>
  /// <returns>The encoded JSON text.</returns>
  public static JsonEncodedText Encode(ReadOnlySpan<char> value, JavaScriptEncoder encoder = default);

  /// <summary>Encodes the string text value as a JSON string.</summary>
  /// <param name="value">The value to convert to JSON encoded text.</param>
  /// <param name="encoder">The encoder to use when escaping the string, or `null` to use the default encoder.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is too large. -or- `value` contains invalid UTF-16 characters.</exception>
  /// <returns>The encoded JSON text.</returns>
  public static JsonEncodedText Encode(string value, JavaScriptEncoder encoder = default);

  /// <summary>Determines whether this instance and a specified object, which must also be a `System.Text.Json.JsonEncodedText` instance, have the same value.</summary>
  /// <param name="obj">The object to compare to this instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether this instance and another specified `System.Text.Json.JsonEncodedText` instance have the same value.</summary>
  /// <param name="other">The object to compare to this instance.</param>
  /// <returns>`true` if this instance and `other` have the same value; otherwise, `false`.</returns>
  public bool Equals(JsonEncodedText other);

  /// <summary>Returns the hash code for this `System.Text.Json.JsonEncodedText`.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Converts the value of this instance to a `System.String`.</summary>
  /// <returns>The underlying UTF-16 encoded string.</returns>
  public string ToString();
}
