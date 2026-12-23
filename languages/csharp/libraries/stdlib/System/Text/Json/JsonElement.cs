using System.Text.Json;

/// <summary>Represents a specific JSON value within a `System.Text.Json.JsonDocument`.</summary>
public struct JsonElement {

  /// <summary>Gets the value at the specified index if the current value is an `System.Text.Json.JsonValueKind.Array`.</summary>
  /// <param name="index">The item index.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Array`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is not in the range [0, `System.Text.Json.JsonElement.GetArrayLength`()).</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The value at the specified index.</returns>
  public JsonElement Item { get; }

  /// <summary>Gets the type of the current JSON value.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The type of the current JSON value.</returns>
  public JsonValueKind ValueKind { get; }

  /// <summary>Gets a JsonElement that can be safely stored beyond the lifetime of the original `System.Text.Json.JsonDocument`.</summary>
  /// <returns>A JsonElement that can be safely stored beyond the lifetime of the original `System.Text.Json.JsonDocument`.</returns>
  public JsonElement Clone();

  /// <summary>Compares the values of two `System.Text.Json.JsonElement` values for equality, including the values of all descendant elements.</summary>
  /// <param name="element1">The first `System.Text.Json.JsonElement` to compare.</param>
  /// <param name="element2">The second `System.Text.Json.JsonElement` to compare.</param>
  /// <returns>`true` if the two values are equal; otherwise, `false`.</returns>
  public static bool DeepEquals(JsonElement element1, JsonElement element2);

  /// <summary>Gets an enumerator to enumerate the values in the JSON array represented by this JsonElement.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Array`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>An enumerator to enumerate the values in the JSON array represented by this JsonElement.</returns>
  public ArrayEnumerator EnumerateArray();

  /// <summary>Gets an enumerator to enumerate the properties in the JSON object represented by this JsonElement.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Object`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>An enumerator to enumerate the properties in the JSON object represented by this JsonElement.</returns>
  public ObjectEnumerator EnumerateObject();

  /// <summary>Gets the number of values contained within the current array value.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Array`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The number of values contained within the current array value.</returns>
  public int GetArrayLength();

  /// <summary>Gets the value of the element as a `System.Boolean`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is neither `System.Text.Json.JsonValueKind.True` nor `System.Text.Json.JsonValueKind.False`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The value of the element as a `System.Boolean`.</returns>
  public bool GetBoolean();

  /// <summary>Gets the current JSON number as a `System.Byte`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.Byte`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as a `System.Byte`.</returns>
  public byte GetByte();

  /// <summary>Gets the value of the element as a byte array.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <exception cref="T:System.FormatException">The value is not encoded as Base64 text and hence cannot be decoded to bytes.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The value decoded as a byte array.</returns>
  public byte[] GetBytesFromBase64();

  /// <summary>Gets the value of the element as a `System.DateTime`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be read as a `System.DateTime`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The value of the element as a `System.DateTime`.</returns>
  public DateTime GetDateTime();

  /// <summary>Gets the value of the element as a `System.DateTimeOffset`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be read as a `System.DateTimeOffset`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The value of the element as a `System.DateTimeOffset`.</returns>
  public DateTimeOffset GetDateTimeOffset();

  /// <summary>Gets the current JSON number as a `System.Decimal`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.Decimal`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as a `System.Decimal`.</returns>
  public decimal GetDecimal();

  /// <summary>Gets the current JSON number as a `System.Double`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.Double`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as a `System.Double`.</returns>
  public double GetDouble();

  /// <summary>Gets the value of the element as a `System.Guid`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.Guid`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The value of the element as a `System.Guid`.</returns>
  public Guid GetGuid();

  /// <summary>Gets the current JSON number as an `System.Int16`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as an `System.Int16`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as an `System.Int16`.</returns>
  public short GetInt16();

  /// <summary>Gets the current JSON number as an `System.Int32`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as an `System.Int32`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as an `System.Int32`.</returns>
  public int GetInt32();

  /// <summary>Gets the current JSON number as an `System.Int64`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.Int64`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as an `System.Int64`.</returns>
  public long GetInt64();

  /// <summary>Gets a `System.Text.Json.JsonElement` representing the value of a required property identified by `utf8PropertyName`.</summary>
  /// <param name="utf8PropertyName">The UTF-8 representation (with no Byte-Order-Mark (BOM)) of the name of the property to return.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Object`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">No property was found with the requested name.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representing the value of the requested property.</returns>
  public JsonElement GetProperty(ReadOnlySpan<byte> utf8PropertyName);

  /// <summary>Gets a `System.Text.Json.JsonElement` representing the value of a required property identified by `propertyName`.</summary>
  /// <param name="propertyName">The name of the property whose value is to be returned.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Object`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">No property was found with the requested name.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representing the value of the requested property.</returns>
  public JsonElement GetProperty(ReadOnlySpan<char> propertyName);

  /// <summary>Gets a `System.Text.Json.JsonElement` representing the value of a required property identified by `propertyName`.</summary>
  /// <param name="propertyName">The name of the property whose value is to be returned.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Object`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">No property was found with the requested name.</exception>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representing the value of the requested property.</returns>
  public JsonElement GetProperty(string propertyName);

  /// <summary>Gets the number of properties contained within the current object value.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Object`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The number of properties contained within the current object value.</returns>
  public int GetPropertyCount();

  /// <summary>Gets a string that represents the original input data backing this value.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The original input data backing this value.</returns>
  public string GetRawText();

  /// <summary>Gets the current JSON number as an `System.SByte`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as an `System.SByte`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as an `System.SByte`.</returns>
  public sbyte GetSByte();

  /// <summary>Gets the current JSON number as a `System.Single`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.Single`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as a `System.Single`.</returns>
  public float GetSingle();

  /// <summary>Gets the value of the element as a `System.String`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is neither `System.Text.Json.JsonValueKind.String` nor `System.Text.Json.JsonValueKind.Null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The value of the element as a `System.String`.</returns>
  public string GetString();

  /// <summary>Gets the current JSON number as a `System.UInt16`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.UInt16`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as a `System.UInt16`.</returns>
  public ushort GetUInt16();

  /// <summary>Gets the current JSON number as a `System.UInt32`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.UInt32`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as a `System.UInt32`.</returns>
  public uint GetUInt32();

  /// <summary>Gets the current JSON number as a `System.UInt64`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.FormatException">The value cannot be represented as a `System.UInt64`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The current JSON number as a `System.UInt64`.</returns>
  public ulong GetUInt64();

  /// <summary>Parses UTF8-encoded text representing a single JSON value into a `System.Text.Json.JsonElement`.</summary>
  /// <param name="utf8Json">The JSON text to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`utf8Json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representation of the JSON value.</returns>
  public static JsonElement Parse(ReadOnlySpan<byte> utf8Json, JsonDocumentOptions options = default);

  /// <summary>Parses text representing a single JSON value into a `System.Text.Json.JsonElement`.</summary>
  /// <param name="json">The JSON text to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <exception cref="T:System.Text.Json.JsonException">`json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representation of the JSON value.</returns>
  public static JsonElement Parse(ReadOnlySpan<char> json, JsonDocumentOptions options = default);

  /// <summary>Parses text representing a single JSON value into a `System.Text.Json.JsonElement`.</summary>
  /// <param name="json">The JSON text to parse.</param>
  /// <param name="options">Options to control the reader behavior during parsing.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` is `null`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`json` does not represent a valid single JSON value.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains unsupported options.</exception>
  /// <returns>A `System.Text.Json.JsonElement` representation of the JSON value.</returns>
  public static JsonElement Parse(string json, JsonDocumentOptions options = default);

  /// <summary>Parses one JSON value (including objects or arrays) from the provided reader.</summary>
  /// <param name="reader">The reader to read.</param>
  /// <exception cref="T:System.ArgumentException">`reader` is using unsupported options.</exception>
  /// <exception cref="T:System.ArgumentException">The current `reader` token does not start or represent a value.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">A value could not be read from the reader.</exception>
  /// <returns>A JsonElement representing the value (and nested values) read from the reader.</returns>
  public static JsonElement ParseValue(ref Utf8JsonReader reader);

  /// <summary>Gets a string representation for the current value appropriate to the value type.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>A string representation for the current value appropriate to the value type.</returns>
  public string ToString();

  /// <summary>Attempts to represent the current JSON number as a `System.Byte`.</summary>
  /// <param name="value">When this method returns, contains the byte equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as a `System.Byte`; otherwise, `false`.</returns>
  public bool TryGetByte(out byte value);

  /// <summary>Attempts to represent the current JSON string as a byte array, assuming that it is Base64 encoded.</summary>
  /// <param name="value">If the method succeeds, contains the decoded binary representation of the Base64 text.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the entire token value is encoded as valid Base64 text and can be successfully decoded to bytes; otherwise, `false`.</returns>
  public bool TryGetBytesFromBase64(out byte[] value);

  /// <summary>Attempts to represent the current JSON string as a `System.DateTime`.</summary>
  /// <param name="value">When this method returns, contains the date and time value equivalent to the current JSON string if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the string can be represented as a `System.DateTime`; otherwise, `false`.</returns>
  public bool TryGetDateTime(out DateTime value);

  /// <summary>Attempts to represent the current JSON string as a `System.DateTimeOffset`.</summary>
  /// <param name="value">When this method returns, contains the date and time value equivalent to the current JSON string if the conversion succeeded, or `System.DateTimeOffset.MinValue` if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the string can be represented as a `System.DateTimeOffset`; otherwise, `false`.</returns>
  public bool TryGetDateTimeOffset(out DateTimeOffset value);

  /// <summary>Attempts to represent the current JSON number as a `System.Decimal`.</summary>
  /// <param name="value">When this method returns, contains the decimal equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as a `System.Decimal`; otherwise, `false`.</returns>
  public bool TryGetDecimal(out decimal value);

  /// <summary>Attempts to represent the current JSON number as a `System.Double`.</summary>
  /// <param name="value">When this method returns, contains a double-precision floating point value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as a `System.Double`; otherwise, `false`.</returns>
  public bool TryGetDouble(out double value);

  /// <summary>Attempts to represent the current JSON string as a `System.Guid`.</summary>
  /// <param name="value">When this method returns, contains the GUID equivalent to the current JSON string if the conversion succeeded, or `System.Guid.Empty` if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the string can be represented as a `System.Guid`; otherwise, `false`.</returns>
  public bool TryGetGuid(out Guid value);

  /// <summary>Attempts to represent the current JSON number as an `System.Int16`.</summary>
  /// <param name="value">When this method returns, contains the 16-bit integer value equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as an `System.Int16`; otherwise, `false`.</returns>
  public bool TryGetInt16(out short value);

  /// <summary>Attempts to represent the current JSON number as an `System.Int32`.</summary>
  /// <param name="value">When this method returns, contains the 32-bit integer value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as an `System.Int32`; otherwise, `false`.</returns>
  public bool TryGetInt32(out int value);

  /// <summary>Attempts to represent the current JSON number as a `System.Int64`.</summary>
  /// <param name="value">When this method returns, contains the 64-bit integer value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as a `System.Int64`; otherwise, `false`.</returns>
  public bool TryGetInt64(out long value);

  /// <summary>Looks for a property named `utf8PropertyName` in the current object, returning a value that indicates whether or not such a property exists. When the property exists, the method assigns its value to the `value` argument.</summary>
  /// <param name="utf8PropertyName">The UTF-8 (with no Byte-Order-Mark (BOM)) representation of the name of the property to return.</param>
  /// <param name="value">Receives the value of the located property.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Object`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the property was found; otherwise, `false`.</returns>
  public bool TryGetProperty(ReadOnlySpan<byte> utf8PropertyName, out JsonElement value);

  /// <summary>Looks for a property named `propertyName` in the current object, returning a value that indicates whether or not such a property exists. When the property exists, the method assigns its value to the `value` argument.</summary>
  /// <param name="propertyName">The name of the property to find.</param>
  /// <param name="value">When this method returns, contains the value of the specified property.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Object`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the property was found; otherwise, `false`.</returns>
  public bool TryGetProperty(ReadOnlySpan<char> propertyName, out JsonElement value);

  /// <summary>Looks for a property named `propertyName` in the current object, returning a value that indicates whether or not such a property exists. When the property exists, its value is assigned to the `value` argument.</summary>
  /// <param name="propertyName">The name of the property to find.</param>
  /// <param name="value">When this method returns, contains the value of the specified property.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Object`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the property was found; otherwise, `false`.</returns>
  public bool TryGetProperty(string propertyName, out JsonElement value);

  /// <summary>Attempts to represent the current JSON number as an `System.SByte`.</summary>
  /// <param name="value">When this method returns, contains the signed byte equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as an `System.SByte`; otherwise, `false`.</returns>
  public bool TryGetSByte(out sbyte value);

  /// <summary>Attempts to represent the current JSON number as a `System.Single`.</summary>
  /// <param name="value">When this method returns, contains the single-precision floating point value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as a `System.Single`; otherwise, `false`.</returns>
  public bool TryGetSingle(out float value);

  /// <summary>Attempts to represent the current JSON number as a `System.UInt16`.</summary>
  /// <param name="value">When this method returns, contains the unsigned 16-bit integer value equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as a `System.UInt16`; otherwise, `false`.</returns>
  public bool TryGetUInt16(out ushort value);

  /// <summary>Attempts to represent the current JSON number as a `System.UInt32`.</summary>
  /// <param name="value">When this method returns, contains unsigned 32-bit integer value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as a `System.UInt32`; otherwise, `false`.</returns>
  public bool TryGetUInt32(out uint value);

  /// <summary>Attempts to represent the current JSON number as a `System.UInt64`.</summary>
  /// <param name="value">When this method returns, contains unsigned 64-bit integer value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.Number`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>`true` if the number can be represented as a `System.UInt64`; otherwise, `false`.</returns>
  public bool TryGetUInt64(out ulong value);

  /// <summary>Attempts to parse one JSON value (including objects or arrays) from the provided reader.</summary>
  /// <param name="reader">The reader to read.</param>
  /// <param name="element">Receives the parsed element.</param>
  /// <exception cref="T:System.ArgumentException">`reader` is using unsupported options.</exception>
  /// <exception cref="T:System.ArgumentException">The current `reader` token does not start or represent a value.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">A value could not be read from the reader.</exception>
  /// <returns>`true` if a value was read and parsed into a JsonElement; `false` if the reader ran out of data while parsing. All other situations result in an exception being thrown.</returns>
  public static bool TryParseValue(ref Utf8JsonReader reader, out Nullable<JsonElement> element);

  /// <summary>Compares the text represented by a UTF8-encoded byte span to the string value of this element.</summary>
  /// <param name="utf8Text">The UTF-8 encoded text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <returns>`true` if the string value of this element has the same UTF-8 encoding as `utf8Text`; otherwise, `false`.</returns>
  public bool ValueEquals(ReadOnlySpan<byte> utf8Text);

  /// <summary>Compares a specified read-only character span to the string value of this element.</summary>
  /// <param name="text">The text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <returns>`true` if the string value of this element matches `text`; otherwise, `false`.</returns>
  public bool ValueEquals(ReadOnlySpan<char> text);

  /// <summary>Compares a specified string to the string value of this element.</summary>
  /// <param name="text">The text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">This value's `System.Text.Json.JsonElement.ValueKind` is not `System.Text.Json.JsonValueKind.String`.</exception>
  /// <returns>`true` if the string value of this element matches `text`; otherwise, `false`.</returns>
  public bool ValueEquals(string text);

  /// <summary>Writes the element to the specified writer as a JSON value.</summary>
  /// <param name="writer">The writer to which to write the element.</param>
  /// <exception cref="T:System.ArgumentNullException">The `writer` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Text.Json.JsonElement.ValueKind` of this value is `System.Text.Json.JsonValueKind.Undefined`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The parent `System.Text.Json.JsonDocument` has been disposed.</exception>
  public void WriteTo(Utf8JsonWriter writer);

  /// <summary>Represents an enumerator for the contents of a JSON array.</summary>
  public struct ArrayEnumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public JsonElement Current { get; }

    /// <summary>Releases the resources used by this `System.Text.Json.JsonElement.ArrayEnumerator` instance.</summary>
    public void Dispose();

    /// <summary>Returns an enumerator that iterates through a collection.</summary>
    /// <returns>An enumerator that can be used to iterate through the array.</returns>
    public ArrayEnumerator GetEnumerator();

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
    public void Reset();
  }

  /// <summary>Represents an enumerator for the properties of a JSON object.</summary>
  public struct ObjectEnumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public JsonProperty Current { get; }

    /// <summary>Releases the resources used by this `System.Text.Json.JsonElement.ObjectEnumerator` instance.</summary>
    public void Dispose();

    /// <summary>Returns an enumerator that iterates the properties of an object.</summary>
    /// <returns>An enumerator that can be used to iterate through the object.</returns>
    public ObjectEnumerator GetEnumerator();

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
    public void Reset();
  }
}
