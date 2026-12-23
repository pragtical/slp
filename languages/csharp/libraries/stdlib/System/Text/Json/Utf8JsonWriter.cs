using System.Text.Json;

/// <summary>Provides a high-performance API for forward-only, non-cached writing of UTF-8 encoded JSON text.</summary>
public class Utf8JsonWriter {

  /// <summary>Gets the total number of bytes committed to the output by the current instance so far.</summary>
  /// <returns>The total number of bytes committed to the output by the `System.Text.Json.Utf8JsonWriter` so far.</returns>
  public long BytesCommitted { get; }

  /// <summary>Gets the number of bytes written by the `System.Text.Json.Utf8JsonWriter` so far that have not yet been flushed to the output and committed.</summary>
  /// <returns>The number of bytes written so far by the `System.Text.Json.Utf8JsonWriter` that have not yet been flushed to the output and committed.</returns>
  public int BytesPending { get; }

  /// <summary>Gets the depth of the current token.</summary>
  /// <returns>The depth of the current token.</returns>
  public int CurrentDepth { get; }

  /// <summary>Gets the custom behavior when writing JSON using this instance, which indicates whether to format the output while writing, whether to skip structural JSON validation, and which characters to escape.</summary>
  /// <returns>The custom behavior of this instance of the writer for formatting, validating, and escaping.</returns>
  public JsonWriterOptions Options { get; }

  /// <summary>Initializes a new instance of the `System.Text.Json.Utf8JsonWriter` class using the specified `System.Buffers.IBufferWriter` to write the output to and customization options.</summary>
  /// <param name="bufferWriter">The destination for writing JSON text.</param>
  /// <param name="options">Defines the customized behavior of the `System.Text.Json.Utf8JsonWriter`. By default, it writes minimized JSON (with no extra white space) and validates that the JSON being written is structurally valid according to the JSON RFC.</param>
  /// <exception cref="T:System.ArgumentNullException">`bufferWriter` is `null`.</exception>
  public Utf8JsonWriter(IBufferWriter<byte> bufferWriter, JsonWriterOptions options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Utf8JsonWriter` class using the specified stream to write the output to and customization options.</summary>
  /// <param name="utf8Json">The destination for writing JSON text.</param>
  /// <param name="options">Defines the customized behavior of the `System.Text.Json.Utf8JsonWriter`. By default, it writes minimized JSON (with no extra white space) and validates that the JSON being written is structurally valid according to the JSON RFC.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  public Utf8JsonWriter(Stream utf8Json, JsonWriterOptions options = default);

  /// <summary>Commits any leftover JSON text that has not yet been flushed and releases all resources used by the current instance.</summary>
  public void Dispose();

  /// <summary>Asynchronously commits any leftover JSON text that has not yet been flushed and releases all resources used by the current instance.</summary>
  /// <returns>A task representing the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Commits the JSON text written so far, which makes it visible to the output destination.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  public void Flush();

  /// <summary>Asynchronously commits the JSON text written so far, which makes it visible to the output destination.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken = default);

  /// <summary>Resets the internal state of this instance so that it can be reused.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  public void Reset();

  /// <summary>Resets the internal state of this instance so that it can be reused with a new instance of `System.Buffers.IBufferWriter`.</summary>
  /// <param name="bufferWriter">The destination for writing JSON text.</param>
  /// <exception cref="T:System.ArgumentNullException">`bufferWriter` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  public void Reset(IBufferWriter<byte> bufferWriter);

  /// <summary>Call `Reset(bufferWriter, options)`.</summary>
  public void Reset(IBufferWriter<byte> bufferWriter, JsonWriterOptions options);

  /// <summary>Resets the internal state of this instance so that it can be reused with a new instance of `System.IO.Stream`.</summary>
  /// <param name="utf8Json">The destination for writing JSON text.</param>
  /// <exception cref="T:System.ArgumentNullException">`utf8Json` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This instance has been disposed.</exception>
  public void Reset(Stream utf8Json);

  /// <summary>Call `Reset(utf8Json, options)`.</summary>
  public void Reset(Stream utf8Json, JsonWriterOptions options);

  /// <summary>Writes the property name and raw bytes value (as a Base64 encoded JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded name of the property to write.</param>
  /// <param name="bytes">The binary data to write as Base64 encoded text.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteBase64String(ReadOnlySpan<byte> utf8PropertyName, ReadOnlySpan<byte> bytes);

  /// <summary>Writes the property name and raw bytes value (as a Base64 encoded JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="bytes">The binary data to write as Base64 encoded text.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteBase64String(ReadOnlySpan<char> propertyName, ReadOnlySpan<byte> bytes);

  /// <summary>Writes the property name and raw bytes value (as a Base64 encoded JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="bytes">The binary data to write as Base64 encoded text.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteBase64String(string propertyName, ReadOnlySpan<byte> bytes);

  /// <summary>Writes the pre-encoded property name and raw bytes value (as a Base64 encoded JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON-encoded name of the property to write.</param>
  /// <param name="bytes">The binary data to write as Base64 encoded text.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteBase64String(JsonEncodedText propertyName, ReadOnlySpan<byte> bytes);

  /// <summary>Writes the raw bytes value as a Base64 encoded JSON string.</summary>
  /// <param name="bytes">The binary data to be written as a Base64 encoded JSON string.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteBase64StringValue(ReadOnlySpan<byte> bytes);

  /// <summary>Writes a property name specified as a read-only span of bytes and a `System.Boolean` value (as a JSON literal true or false) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON literal true or false as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteBoolean(ReadOnlySpan<byte> utf8PropertyName, bool value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.Boolean` value (as a JSON literal true or false) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON literal true or false as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteBoolean(ReadOnlySpan<char> propertyName, bool value);

  /// <summary>Writes a property name specified as a string and a `System.Boolean` value (as a JSON literal true or false) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON literal true or false as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteBoolean(string propertyName, bool value);

  /// <summary>Writes the pre-encoded property name and `System.Boolean` value (as a JSON literal true or false) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON literal true or false as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteBoolean(JsonEncodedText propertyName, bool value);

  /// <summary>Writes a `System.Boolean` value (as a JSON literal true or false).</summary>
  /// <param name="value">The value to be written as a JSON literal true or false.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteBooleanValue(bool value);

  /// <summary>Writes a UTF-8 text value as a JSON comment.</summary>
  /// <param name="utf8Value">The UTF-8 encoded value to be written as a JSON comment within `/*..*/`.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large. -or- `utf8Value` contains a comment delimiter (that is, `*/`).</exception>
  public void WriteCommentValue(ReadOnlySpan<byte> utf8Value);

  /// <summary>Writes a UTF-16 text value as a JSON comment.</summary>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON comment within `/*..*/`.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large. -or- `value` contains a comment delimiter (that is, `*/`).</exception>
  public void WriteCommentValue(ReadOnlySpan<char> value);

  /// <summary>Writes a string text value as a JSON comment.</summary>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON comment within `/*..*/`.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large. -or- `value` contains a comment delimiter (that is, `*/`).</exception>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  public void WriteCommentValue(string value);

  /// <summary>Writes the end of a JSON array.</summary>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteEndArray();

  /// <summary>Writes the end of a JSON object.</summary>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteEndObject();

  /// <summary>Writes a property name specified as a read-only span of bytes and the JSON literal null as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNull(ReadOnlySpan<byte> utf8PropertyName);

  /// <summary>Writes a property name specified as a read-only character span and the JSON literal null as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNull(ReadOnlySpan<char> propertyName);

  /// <summary>Writes a property name specified as a string and the JSON literal null as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteNull(string propertyName);

  /// <summary>Writes the pre-encoded property name and the JSON literal null as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteNull(JsonEncodedText propertyName);

  /// <summary>Writes the JSON literal null.</summary>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteNullValue();

  /// <summary>Writes a property name specified as a read-only span of bytes and a `System.Decimal` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<byte> utf8PropertyName, decimal value);

  /// <summary>Writes a property name specified as a read-only span of bytes and a `System.Double` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<byte> utf8PropertyName, double value);

  /// <summary>Writes a property name specified as a read-only span of bytes and an `System.Int32` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<byte> utf8PropertyName, int value);

  /// <summary>Writes a property name specified as a read-only span of bytes and an `System.Int64` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<byte> utf8PropertyName, long value);

  /// <summary>Writes a property name specified as a read-only span of bytes and a `System.Single` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<byte> utf8PropertyName, float value);

  /// <summary>Writes a property name specified as a read-only span of bytes and a `System.UInt32` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<byte> utf8PropertyName, uint value);

  /// <summary>Writes a property name specified as a read-only span of bytes and a `System.UInt64` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<byte> utf8PropertyName, ulong value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.Decimal` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<char> propertyName, decimal value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.Double` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<char> propertyName, double value);

  /// <summary>Writes a property name specified as a read-only character span and an `System.Int32` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<char> propertyName, int value);

  /// <summary>Writes a property name specified as a read-only character span and an `System.Int64` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<char> propertyName, long value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.Single` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<char> propertyName, float value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.UInt32` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<char> propertyName, uint value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.UInt64` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteNumber(ReadOnlySpan<char> propertyName, ulong value);

  /// <summary>Writes a property name specified as a string and a `System.Decimal` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteNumber(string propertyName, decimal value);

  /// <summary>Writes a property name specified as a string and a `System.Double` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteNumber(string propertyName, double value);

  /// <summary>Writes a property name specified as a string and an `System.Int32` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteNumber(string propertyName, int value);

  /// <summary>Writes a property name specified as a string and an `System.Int64` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteNumber(string propertyName, long value);

  /// <summary>Writes a property name specified as a string and a `System.Single` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteNumber(string propertyName, float value);

  /// <summary>Writes a property name specified as a string and a `System.UInt32` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteNumber(string propertyName, uint value);

  /// <summary>Writes a property name specified as a string and a `System.UInt64` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteNumber(string propertyName, ulong value);

  /// <summary>Writes the pre-encoded property name and `System.Decimal` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteNumber(JsonEncodedText propertyName, decimal value);

  /// <summary>Writes the pre-encoded property name and `System.Double` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteNumber(JsonEncodedText propertyName, double value);

  /// <summary>Writes the pre-encoded property name and `System.Int32` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteNumber(JsonEncodedText propertyName, int value);

  /// <summary>Writes the pre-encoded property name and `System.Int64` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteNumber(JsonEncodedText propertyName, long value);

  /// <summary>Writes the pre-encoded property name and `System.Single` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteNumber(JsonEncodedText propertyName, float value);

  /// <summary>Writes the pre-encoded property name and `System.UInt32` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteNumber(JsonEncodedText propertyName, uint value);

  /// <summary>Writes the pre-encoded property name and `System.UInt64` value (as a JSON number) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON number as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteNumber(JsonEncodedText propertyName, ulong value);

  /// <summary>Writes a `System.Decimal` value (as a JSON number).</summary>
  /// <param name="value">The value to be written as a JSON number.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteNumberValue(decimal value);

  /// <summary>Writes a `System.Double` value (as a JSON number).</summary>
  /// <param name="value">The value to be written as a JSON number.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteNumberValue(double value);

  /// <summary>Writes an `System.Int32` value (as a JSON number).</summary>
  /// <param name="value">The value to be written as a JSON number.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteNumberValue(int value);

  /// <summary>Writes an `System.Int64` value (as a JSON number).</summary>
  /// <param name="value">The value to be written as a JSON number.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteNumberValue(long value);

  /// <summary>Writes a `System.Single` value (as a JSON number).</summary>
  /// <param name="value">The value to be written as a JSON number.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteNumberValue(float value);

  /// <summary>Writes a `System.UInt32` value (as a JSON number).</summary>
  /// <param name="value">The value to be written as a JSON number.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteNumberValue(uint value);

  /// <summary>Writes a `System.UInt64` value (as a JSON number).</summary>
  /// <param name="value">The value to be written as a JSON number.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteNumberValue(ulong value);

  /// <summary>Writes the UTF-8 property name (as a JSON string) as the first part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this write operation would produce invalid JSON.</exception>
  public void WritePropertyName(ReadOnlySpan<byte> utf8PropertyName);

  /// <summary>Writes the property name (as a JSON string) as the first part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this write operation would produce invalid JSON.</exception>
  public void WritePropertyName(ReadOnlySpan<char> propertyName);

  /// <summary>Writes the property name (as a JSON string) as the first part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  public void WritePropertyName(string propertyName);

  /// <summary>Writes the pre-encoded property name (as a JSON string) as the first part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this write operation would produce invalid JSON.</exception>
  public void WritePropertyName(JsonEncodedText propertyName);

  /// <summary>Writes the input as JSON content. It is expected that the input content is a single complete JSON value.</summary>
  /// <param name="utf8Json">The raw JSON content to write.</param>
  /// <param name="skipInputValidation">`false` to validate if the input is an RFC 8259-compliant JSON payload; `true` to skip validation.</param>
  /// <exception cref="T:System.ArgumentException">The length of the input is zero or equal to `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`skipInputValidation` is `false`, and the input is not a valid, complete, single JSON value according to the JSON RFC or the input JSON exceeds a recursive depth of 64.</exception>
  public void WriteRawValue(ReadOnlySequence<byte> utf8Json, bool skipInputValidation = false);

  /// <summary>Writes the input as JSON content. It is expected that the input content is a single complete JSON value.</summary>
  /// <param name="utf8Json">The raw JSON content to write.</param>
  /// <param name="skipInputValidation">`false` to validate if the input is an RFC 8259-compliant JSON payload; `true` otherwise.</param>
  /// <exception cref="T:System.ArgumentException">The length of the input is zero or equal to `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`skipInputValidation` is `false`, and the input is not a valid, complete, single JSON value according to the JSON RFC, or the input JSON exceeds a recursive depth of 64.</exception>
  public void WriteRawValue(ReadOnlySpan<byte> utf8Json, bool skipInputValidation = false);

  /// <summary>Writes the input as JSON content. It is expected that the input content is a single complete JSON value.</summary>
  /// <param name="json">The raw JSON content to write.</param>
  /// <param name="skipInputValidation">`false` to validate if the input is an RFC 8259-compliant JSON payload; `true` otherwise.</param>
  /// <exception cref="T:System.ArgumentException">The length of the input is zero or greater than 715,827,882 (`System.Int32.MaxValue` / 3).</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`skipInputValidation` is `false`, and the input is not a valid, complete, single JSON value according to the JSON RFC, or the input JSON exceeds a recursive depth of 64.</exception>
  public void WriteRawValue(ReadOnlySpan<char> json, bool skipInputValidation = false);

  /// <summary>Writes the input as JSON content. It is expected that the input content is a single complete JSON value.</summary>
  /// <param name="json">The raw JSON content to write.</param>
  /// <param name="skipInputValidation">`false` to validate if the input is an RFC 8259-compliant JSON payload; `true` otherwise.</param>
  /// <exception cref="T:System.ArgumentNullException">`json` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of the input is zero or greater than 715,827,882 (`System.Int32.MaxValue` / 3).</exception>
  /// <exception cref="T:System.Text.Json.JsonException">`skipInputValidation` is `false`, and the input is not a valid, complete, single JSON value according to the JSON RFC, or the input JSON exceeds a recursive depth of 64.</exception>
  public void WriteRawValue(string json, bool skipInputValidation = false);

  /// <summary>Writes the beginning of a JSON array.</summary>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON exceeds the maximum depth of 1,000. -or- Validation is enabled, and this write operation would produce invalid JSON.</exception>
  public void WriteStartArray();

  /// <summary>Writes the beginning of a JSON array with a property name specified as a read-only span of bytes as the key.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON array to be written.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON exceeds the maximum depth of 1,000. -or- Validation is enabled, and this write operation would produce invalid JSON.</exception>
  public void WriteStartArray(ReadOnlySpan<byte> utf8PropertyName);

  /// <summary>Writes the beginning of a JSON array with a property name specified as a read-only character span as the key.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON array to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON exceeds the maximum depth of 1,000. -or- Validation is enabled, and this write operation would produce invalid JSON.</exception>
  public void WriteStartArray(ReadOnlySpan<char> propertyName);

  /// <summary>Writes the beginning of a JSON array with a property name specified as a string as the key.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON array to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON exceeds the maximum depth of 1,000. -or- Validation is enabled, and this write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteStartArray(string propertyName);

  /// <summary>Writes the beginning of a JSON array with a pre-encoded property name as the key.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON array to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON has exceeded the maximum depth of 1,000. -or- Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteStartArray(JsonEncodedText propertyName);

  /// <summary>Writes the beginning of a JSON object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON exceeds the maximum depth of 1,000. -or- Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteStartObject();

  /// <summary>Writes the beginning of a JSON object with a property name specified as a read-only span of bytes as the key.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON exceeds the maximum depth of 1,000. -or- Validation is enabled, and this write operation would produce invalid JSON.</exception>
  public void WriteStartObject(ReadOnlySpan<byte> utf8PropertyName);

  /// <summary>Writes the beginning of a JSON object with a property name specified as a read-only character span as the key.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON exceeds the maximum depth of 1,000. -or- Validation is enabled, and this write operation would produce invalid JSON.</exception>
  public void WriteStartObject(ReadOnlySpan<char> propertyName);

  /// <summary>Writes the beginning of a JSON object with a property name specified as a string as the key.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON exceeds the maximum depth of 1,000. -or- Validation is enabled, and this write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteStartObject(string propertyName);

  /// <summary>Writes the beginning of a JSON object with a pre-encoded property name as the key.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <exception cref="T:System.InvalidOperationException">The depth of the JSON has exceeded the maximum depth of 1,000. -or- Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteStartObject(JsonEncodedText propertyName);

  /// <summary>Writes a UTF-8 property name and a `System.DateTime` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<byte> utf8PropertyName, DateTime value);

  /// <summary>Writes a UTF-8 property name and a `System.DateTimeOffset` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<byte> utf8PropertyName, DateTimeOffset value);

  /// <summary>Writes a UTF-8 property name and a `System.Guid` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<byte> utf8PropertyName, Guid value);

  /// <summary>Writes a UTF-8 property name and UTF-8 text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="utf8Value">The UTF-8 encoded value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<byte> utf8PropertyName, ReadOnlySpan<byte> utf8Value);

  /// <summary>Writes a UTF-8 property name and UTF-16 text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<byte> utf8PropertyName, ReadOnlySpan<char> value);

  /// <summary>Writes a UTF-8 property name and string text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<byte> utf8PropertyName, string value);

  /// <summary>Writes the UTF-8 property name and pre-encoded value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="utf8PropertyName">The UTF-8 encoded property name of the JSON object to be written.</param>
  /// <param name="value">The JSON encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and this method would result in writing invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<byte> utf8PropertyName, JsonEncodedText value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.DateTime` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<char> propertyName, DateTime value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.DateTimeOffset` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<char> propertyName, DateTimeOffset value);

  /// <summary>Writes a property name specified as a read-only character span and a `System.Guid` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<char> propertyName, Guid value);

  /// <summary>Writes a UTF-16 property name and UTF-8 text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="utf8Value">The UTF-8 encoded value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<char> propertyName, ReadOnlySpan<byte> utf8Value);

  /// <summary>Writes a UTF-16 property name and UTF-16 text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<char> propertyName, ReadOnlySpan<char> value);

  /// <summary>Writes a UTF-16 property name and string text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<char> propertyName, string value);

  /// <summary>Writes the property name and pre-encoded value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The JSON encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(ReadOnlySpan<char> propertyName, JsonEncodedText value);

  /// <summary>Writes a property name specified as a string and a `System.DateTime` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteString(string propertyName, DateTime value);

  /// <summary>Writes a property name specified as a string and a `System.DateTimeOffset` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteString(string propertyName, DateTimeOffset value);

  /// <summary>Writes a property name specified as a string and a `System.Guid` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteString(string propertyName, Guid value);

  /// <summary>Writes a property name specified as a string and a UTF-8 text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="utf8Value">The UTF-8 encoded value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteString(string propertyName, ReadOnlySpan<byte> utf8Value);

  /// <summary>Writes a property name specified as a string and a UTF-16 text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteString(string propertyName, ReadOnlySpan<char> value);

  /// <summary>Writes a property name specified as a string and a string text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The UTF-16 encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name or value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteString(string propertyName, string value);

  /// <summary>Writes the property name and pre-encoded value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The JSON encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified property name is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `propertyName` parameter is `null`.</exception>
  public void WriteString(string propertyName, JsonEncodedText value);

  /// <summary>Writes the pre-encoded property name and `System.DateTime` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(JsonEncodedText propertyName, DateTime value);

  /// <summary>Writes the pre-encoded property name and `System.DateTimeOffset` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(JsonEncodedText propertyName, DateTimeOffset value);

  /// <summary>Writes the pre-encoded property name and `System.Guid` value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(JsonEncodedText propertyName, Guid value);

  /// <summary>Writes the pre-encoded property name and UTF-8 text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="utf8Value">The UTF-8 encoded value to be written as a JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(JsonEncodedText propertyName, ReadOnlySpan<byte> utf8Value);

  /// <summary>Writes the pre-encoded property name and text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(JsonEncodedText propertyName, ReadOnlySpan<char> value);

  /// <summary>Writes the pre-encoded property name and string text value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(JsonEncodedText propertyName, string value);

  /// <summary>Writes the pre-encoded property name and pre-encoded value (as a JSON string) as part of a name/value pair of a JSON object.</summary>
  /// <param name="propertyName">The JSON encoded property name of the JSON object to be transcoded and written as UTF-8.</param>
  /// <param name="value">The JSON encoded value to be written as a UTF-8 transcoded JSON string as part of the name/value pair.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteString(JsonEncodedText propertyName, JsonEncodedText value);

  /// <summary>Writes a `System.DateTime` value (as a JSON string).</summary>
  /// <param name="value">The value to be written as a JSON string.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteStringValue(DateTime value);

  /// <summary>Writes a `System.DateTimeOffset` value (as a JSON string).</summary>
  /// <param name="value">The value to be written as a JSON string.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteStringValue(DateTimeOffset value);

  /// <summary>Writes a `System.Guid` value (as a JSON string).</summary>
  /// <param name="value">The value to be written as a JSON string.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the operation would result in writing invalid JSON.</exception>
  public void WriteStringValue(Guid value);

  /// <summary>Writes a UTF-8 text value (as a JSON string).</summary>
  /// <param name="utf8Value">The UTF-8 encoded value to be written as a JSON string.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteStringValue(ReadOnlySpan<byte> utf8Value);

  /// <summary>Writes a UTF-16 text value (as a JSON string).</summary>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON string.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteStringValue(ReadOnlySpan<char> value);

  /// <summary>Writes a string text value (as a JSON string).</summary>
  /// <param name="value">The UTF-16 encoded value to be written as a UTF-8 transcoded JSON string.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteStringValue(string value);

  /// <summary>Writes the pre-encoded text value (as a JSON string).</summary>
  /// <param name="value">The JSON encoded value to be written as a UTF-8 transcoded JSON string.</param>
  /// <exception cref="T:System.InvalidOperationException">Validation is enabled, and the write operation would produce invalid JSON.</exception>
  public void WriteStringValue(JsonEncodedText value);

  /// <summary>Writes the UTF-8 text value segment as a partial JSON string.</summary>
  /// <param name="value">The UTF-8 encoded value to be written as a JSON string element of a JSON array.</param>
  /// <param name="isFinalSegment">Indicates that this is the final segment of the string.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">When validation is enabled, this would result in invalid JSON being written, or if the previously written segment (if any) was not written with this same overload.</exception>
  public void WriteStringValueSegment(ReadOnlySpan<byte> value, bool isFinalSegment);

  /// <summary>Writes the text value segment as a partial JSON string.</summary>
  /// <param name="value">The value to write.</param>
  /// <param name="isFinalSegment">Indicates that this is the final segment of the string.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">When validation is enabled, this would result in invalid JSON being written, or if the previously written segment (if any) was not written with this same overload.</exception>
  public void WriteStringValueSegment(ReadOnlySpan<char> value, bool isFinalSegment);

  /// <summary>Writes the input bytes as a partial JSON string.</summary>
  /// <param name="value">The bytes to be written as a JSON string element of a JSON array.</param>
  /// <param name="isFinalSegment">Indicates that this is the final segment of the string.</param>
  /// <exception cref="T:System.ArgumentException">The specified value is too large.</exception>
  /// <exception cref="T:System.InvalidOperationException">When validation is enabled, this would result in invalid JSON being written, or if the previously written segment (if any) was not written with this same overload.</exception>
  public void WriteBase64StringSegment(ReadOnlySpan<byte> value, bool isFinalSegment);
}
