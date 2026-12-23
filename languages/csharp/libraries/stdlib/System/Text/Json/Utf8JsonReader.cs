using System.Text.Json;

/// <summary>Provides a high-performance API for forward-only, read-only access to UTF-8 encoded JSON text.</summary>
public struct Utf8JsonReader {

  /// <summary>Gets the total number of bytes consumed so far by this instance of the `System.Text.Json.Utf8JsonReader`.</summary>
  /// <returns>The total number of bytes consumed so far.</returns>
  public long BytesConsumed { get; }

  /// <summary>Gets the depth of the current token.</summary>
  /// <returns>The depth of the current token.</returns>
  public int CurrentDepth { get; }

  /// <summary>Gets the current `System.Text.Json.Utf8JsonReader` state to pass to a `System.Text.Json.Utf8JsonReader` constructor with more data.</summary>
  /// <returns>The current reader state.</returns>
  public JsonReaderState CurrentState { get; }

  /// <summary>Gets a value that indicates which `Value` property to use to get the token value.</summary>
  /// <returns>`true` if `System.Text.Json.Utf8JsonReader.ValueSequence` should be used to get the token value; `false` if `System.Text.Json.Utf8JsonReader.ValueSpan` should be used instead.</returns>
  public bool HasValueSequence { get; }

  /// <summary>Gets a value that indicates whether all the JSON data was provided or there is more data to come.</summary>
  /// <returns>`true` if the reader was constructed with the input span or sequence containing the entire JSON data to process; `false` if the reader was constructed with an input span or sequence that may contain partial JSON data with more data to follow.</returns>
  public bool IsFinalBlock { get; }

  /// <summary>Gets the current `System.SequencePosition` within the provided UTF-8 encoded input ReadOnlySequence&lt;byte&gt; or a default `System.SequencePosition` if the `System.Text.Json.Utf8JsonReader` struct was constructed with a ReadOnlySpan&lt;byte&gt;.</summary>
  /// <returns>The current `System.SequencePosition` within the provided UTF-8 encoded input ReadOnlySequence&lt;byte&gt; or a default `System.SequencePosition` if the `System.Text.Json.Utf8JsonReader` struct was constructed with a ReadOnlySpan&lt;byte&gt;.</returns>
  public SequencePosition Position { get; }

  /// <summary>Gets the index that the last processed JSON token starts at (within the given UTF-8 encoded input text), skipping any white space.</summary>
  /// <returns>The starting index of the last processed JSON token within the given UTF-8 encoded input text.</returns>
  public long TokenStartIndex { get; }

  /// <summary>Gets the type of the last processed JSON token in the UTF-8 encoded JSON text.</summary>
  /// <returns>The type of the last processed JSON token.</returns>
  public JsonTokenType TokenType { get; }

  /// <summary>Gets a value that indicates whether the current `System.Text.Json.Utf8JsonReader.ValueSpan` or `System.Text.Json.Utf8JsonReader.ValueSequence` properties contain escape sequences per RFC 8259 section 7, and therefore require unescaping before being consumed.</summary>
  public bool ValueIsEscaped { get; }

  /// <summary>Gets the raw value of the last processed token as a ReadOnlySequence&lt;byte&gt; slice of the input payload, only if the token is contained within multiple segments.</summary>
  /// <returns>A byte read-only sequence.</returns>
  public ReadOnlySequence<byte> ValueSequence { get; }

  /// <summary>Gets the raw value of the last processed token as a ReadOnlySpan&lt;byte&gt; slice of the input payload, if the token fits in a single segment or if the reader was constructed with a JSON payload contained in a ReadOnlySpan&lt;byte&gt;.</summary>
  /// <returns>A read-only span of bytes.</returns>
  public ReadOnlySpan<byte> ValueSpan { get; }

  /// <summary>Initializes a new instance of the `System.Text.Json.Utf8JsonReader` structure that processes a read-only sequence of UTF-8 encoded text and indicates whether the input contains all the text to process.</summary>
  /// <param name="jsonData">The UTF-8 encoded JSON text to process.</param>
  /// <param name="isFinalBlock">`true` to indicate that the input sequence contains the entire data to process; `false` to indicate that the input span contains partial data with more data to follow.</param>
  /// <param name="state">The reader state. If this is the first call to the constructor, pass the default state; otherwise, pass the value of the `System.Text.Json.Utf8JsonReader.CurrentState` property from the previous instance of the `System.Text.Json.Utf8JsonReader`.</param>
  public Utf8JsonReader(ReadOnlySequence<byte> jsonData, bool isFinalBlock, JsonReaderState state);

  /// <summary>Initializes a new instance of the `System.Text.Json.Utf8JsonReader` structure that processes a read-only sequence of UTF-8 encoded text using the specified options.</summary>
  /// <param name="jsonData">The UTF-8 encoded JSON text to process.</param>
  /// <param name="options">Options that define customized behavior of the `System.Text.Json.Utf8JsonReader` that differs from the JSON RFC (for example, how to handle comments or maximum depth allowed when reading). By default, the `System.Text.Json.Utf8JsonReader` follows the JSON RFC strictly; comments within the JSON are invalid, and the maximum depth is 64.</param>
  public Utf8JsonReader(ReadOnlySequence<byte> jsonData, JsonReaderOptions options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Utf8JsonReader` structure that processes a read-only span of UTF-8 encoded text and indicates whether the input contains all the text to process.</summary>
  /// <param name="jsonData">The UTF-8 encoded JSON text to process.</param>
  /// <param name="isFinalBlock">`true` to indicate that the input sequence contains the entire data to process; `false` to indicate that the input span contains partial data with more data to follow.</param>
  /// <param name="state">The reader state. If this is the first call to the constructor, pass the default state; otherwise, pass the value of the `System.Text.Json.Utf8JsonReader.CurrentState` property from the previous instance of the `System.Text.Json.Utf8JsonReader`.</param>
  public Utf8JsonReader(ReadOnlySpan<byte> jsonData, bool isFinalBlock, JsonReaderState state);

  /// <summary>Initializes a new instance of the `System.Text.Json.Utf8JsonReader` structure that processes a read-only span of UTF-8 encoded text using the specified options.</summary>
  /// <param name="jsonData">The UTF-8 encoded JSON text to process.</param>
  /// <param name="options">Options that define customized behavior of the `System.Text.Json.Utf8JsonReader` that differs from the JSON RFC (for example, how to handle comments or maximum depth allowed when reading). By default, the `System.Text.Json.Utf8JsonReader` follows the JSON RFC strictly; comments within the JSON are invalid, and the maximum depth is 64.</param>
  public Utf8JsonReader(ReadOnlySpan<byte> jsonData, JsonReaderOptions options = default);

  /// <summary>Copies the current JSON token value from the source, unescaped, as UTF-8 bytes to a buffer.</summary>
  /// <param name="utf8Destination">A buffer to write the unescaped UTF-8 bytes into.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token is not a string, that is, it's not `System.Text.Json.JsonTokenType.String` or `System.Text.Json.JsonTokenType.PropertyName`. -or- The JSON string contains invalid UTF-8 bytes or invalid UTF-16 surrogates.</exception>
  /// <exception cref="T:System.ArgumentException">The destination buffer is too small to hold the unescaped value.</exception>
  /// <returns>The number of bytes written to `utf8Destination`.</returns>
  public int CopyString(Span<byte> utf8Destination);

  /// <summary>Copies the current JSON token value from the source, unescaped, as UTF-16 characters to a buffer.</summary>
  /// <param name="destination">A buffer to write the transcoded UTF-16 characters into.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token is not a string, that is, it's not `System.Text.Json.JsonTokenType.String` or `System.Text.Json.JsonTokenType.PropertyName`. -or- The JSON string contains invalid UTF-8 bytes or invalid UTF-16 surrogates.</exception>
  /// <exception cref="T:System.ArgumentException">The destination buffer is too small to hold the unescaped value.</exception>
  /// <returns>The number of characters written to `destination`.</returns>
  public int CopyString(Span<char> destination);

  /// <summary>Reads the next JSON token value from the source as a `System.Boolean`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token isn't a Boolean value (that is, `System.Text.Json.JsonTokenType.True` or `System.Text.Json.JsonTokenType.False`).</exception>
  /// <returns>`true` if the `System.Text.Json.Utf8JsonReader.TokenType` is `System.Text.Json.JsonTokenType.True`; `false` if the `System.Text.Json.Utf8JsonReader.TokenType` is `System.Text.Json.JsonTokenType.False`.</returns>
  public bool GetBoolean();

  /// <summary>Parses the current JSON token value from the source as a `System.Byte`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token is not a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The numeric format of the JSON token value is incorrect (for example, it contains a fractional value or is written in scientific notation). -or- The JSON token value represents a number less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>The value of the UTF-8 encoded token.</returns>
  public byte GetByte();

  /// <summary>Parses the current JSON token value from the source and decodes the Base64 encoded JSON string as a byte array.</summary>
  /// <exception cref="T:System.InvalidOperationException">The type of the JSON token is not a `System.Text.Json.JsonTokenType.String`.</exception>
  /// <exception cref="T:System.FormatException">The value is not encoded as Base64 text, so it can't be decoded to bytes. -or- The value contains invalid or more than two padding characters. -or- The value is incomplete. That is, the JSON string length is not a multiple of 4.</exception>
  /// <returns>The byte array that represents the current JSON token value.</returns>
  public byte[] GetBytesFromBase64();

  /// <summary>Parses the current JSON token value from the source as a comment and transcodes it as a `System.String`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token is not a comment.</exception>
  /// <returns>The comment that represents the current JSON token value.</returns>
  public string GetComment();

  /// <summary>Reads the next JSON token value from the source and parses it to a `System.DateTime`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token isn't a `System.Text.Json.JsonTokenType.String`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value cannot be read as a `System.DateTime`. -or- The entire UTF-8 encoded token value cannot be parsed to a `System.DateTime` value. -or- The JSON token value is of an unsupported format.</exception>
  /// <returns>The date and time value, if the entire UTF-8 encoded token value can be successfully parsed.</returns>
  public DateTime GetDateTime();

  /// <summary>Reads the next JSON token value from the source and parses it to a `System.DateTimeOffset`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token isn't a `System.Text.Json.JsonTokenType.String`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value cannot be read as a `System.DateTimeOffset`. -or- The entire UTF-8 encoded token value cannot be parsed to a `System.DateTimeOffset` value. -or- The JSON token value is of an unsupported format.</exception>
  /// <returns>The date and time offset, if the entire UTF-8 encoded token value can be successfully parsed.</returns>
  public DateTimeOffset GetDateTimeOffset();

  /// <summary>Reads the next JSON token value from the source and parses it to a `System.Decimal`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to a `System.Decimal`.</returns>
  public decimal GetDecimal();

  /// <summary>Reads the next JSON token value from the source and parses it to a `System.Double`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value represents a number less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to a `System.Double`.</returns>
  public double GetDouble();

  /// <summary>Reads the next JSON token value from the source and parses it to a `System.Guid`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token isn't a `System.Text.Json.JsonTokenType.String`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value is in an unsupported format for a Guid. -or- The entire UTF-8 encoded token value cannot be parsed to a `System.Guid` value.</exception>
  /// <returns>The GUID value, if the entire UTF-8 encoded token value can be successfully parsed.</returns>
  public Guid GetGuid();

  /// <summary>Parses the current JSON token value from the source as a `System.Int16`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token is not a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The numeric format of the JSON token value is incorrect (for example, it contains a fractional value or is written in scientific notation). -or- The JSON token value represents a number less than `System.Int16.MinValue` or greater than `System.Int16.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to an `System.Int16`.</returns>
  public short GetInt16();

  /// <summary>Reads the next JSON token value from the source and parses it to an `System.Int32`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value is of the incorrect numeric format. For example, it contains a decimal or is written in scientific notation. -or- The JSON token value represents a number less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to an `System.Int32`.</returns>
  public int GetInt32();

  /// <summary>Reads the next JSON token value from the source and parses it to an `System.Int64`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value is of the incorrect numeric format. For example, it contains a decimal or is written in scientific notation. -or- The JSON token value represents a number less than `System.Int64.MinValue` or greater than `System.Int64.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to an `System.Int64`.</returns>
  public long GetInt64();

  /// <summary>Parses the current JSON token value from the source as an `System.SByte`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token is not a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The numeric format of the JSON token value is incorrect (for example, it contains a fractional value or is written in scientific notation). -or- The JSON token value represents a number less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to an `System.SByte`.</returns>
  public sbyte GetSByte();

  /// <summary>Reads the next JSON token value from the source and parses it to a `System.Single`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value represents a number less than `System.Single.MinValue` or greater than `System.Single.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to a `System.Single`.</returns>
  public float GetSingle();

  /// <summary>Reads the next JSON token value from the source unescaped and transcodes it as a string.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a string (that is, not a `System.Text.Json.JsonTokenType.String`, `System.Text.Json.JsonTokenType.PropertyName`, or `System.Text.Json.JsonTokenType.Null`). -or- The JSON string contains invalid UTF-8 bytes or invalid UTF-16 surrogates.</exception>
  /// <returns>The token value parsed to a string, or `null` if `System.Text.Json.Utf8JsonReader.TokenType` is `System.Text.Json.JsonTokenType.Null`.</returns>
  public string GetString();

  /// <summary>Parses the current JSON token value from the source as a `System.UInt16`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token is not a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The numeric format of the JSON token value is incorrect (for example, it contains a fractional value or is written in scientific notation). -or- The JSON token value represents a number less than `System.UInt16.MinValue` or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to a `System.UInt16`.</returns>
  public ushort GetUInt16();

  /// <summary>Reads the next JSON token value from the source and parses it to a `System.UInt32`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value is of the incorrect numeric format. For example, it contains a decimal or is written in scientific notation. -or- The JSON token value represents a number less than `System.UInt32.MinValue` or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to a `System.UInt32`.</returns>
  public uint GetUInt32();

  /// <summary>Reads the next JSON token value from the source and parses it to a `System.UInt64`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <exception cref="T:System.FormatException">The JSON token value is of the incorrect numeric format. For example, it contains a decimal or is written in scientific notation. -or- The JSON token value represents a number less than `System.UInt64.MinValue` or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>The UTF-8 encoded token value parsed to a `System.UInt64`.</returns>
  public ulong GetUInt64();

  /// <summary>Reads the next JSON token from the input source.</summary>
  /// <exception cref="T:System.Text.Json.JsonException">An invalid JSON token according to the JSON RFC is encountered. -or- The current depth exceeds the recursive limit set by the maximum depth.</exception>
  /// <returns>`true` if the token was read successfully; otherwise, `false`.</returns>
  public bool Read();

  /// <summary>Skips the children of the current JSON token.</summary>
  /// <exception cref="T:System.InvalidOperationException">The reader was given partial data with more data to follow (that is, `System.Text.Json.Utf8JsonReader.IsFinalBlock` is `false`).</exception>
  /// <exception cref="T:System.Text.Json.JsonException">An invalid JSON token was encountered while skipping, according to the JSON RFC. -or- The current depth exceeds the recursive limit set by the maximum depth.</exception>
  public void Skip();

  /// <summary>Tries to parse the current JSON token value from the source as a `System.Byte` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the byte equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.Byte` value; otherwise, `false`.</returns>
  public bool TryGetByte(out byte value);

  /// <summary>Tries to parse the current JSON token value from the source and decodes the Base64 encoded JSON string as a byte array and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the decoded binary representation of the Base64 text.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token is not a `System.Text.Json.JsonTokenType.String`.</exception>
  /// <returns>`true` if the entire token value is encoded as valid Base64 text and can be successfully decoded to bytes; otherwise, `false`.</returns>
  public bool TryGetBytesFromBase64(out byte[] value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.DateTime` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the date and time value equivalent to the current JSON string if the conversion succeeded, or `System.DateTime.MinValue` if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token isn't a `System.Text.Json.JsonTokenType.String`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.DateTime` value; otherwise, `false`.</returns>
  public bool TryGetDateTime(out DateTime value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.DateTimeOffset` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the date and time value equivalent to the current JSON string if the conversion succeeded, or `System.DateTimeOffset.MinValue` if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token isn't a `System.Text.Json.JsonTokenType.String`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.DateTimeOffset` value; otherwise, `false`.</returns>
  public bool TryGetDateTimeOffset(out DateTimeOffset value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.Decimal` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the decimal equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.Decimal` value; otherwise, `false`.</returns>
  public bool TryGetDecimal(out decimal value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.Double` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains a double-precision floating point value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.Double` value; otherwise, `false`.</returns>
  public bool TryGetDouble(out double value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.Guid` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the GUID equivalent to the current JSON string if the conversion succeeded, or `System.Guid.Empty` if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The value of the JSON token isn't a `System.Text.Json.JsonTokenType.String`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.Guid` value; otherwise, `false`.</returns>
  public bool TryGetGuid(out Guid value);

  /// <summary>Tries to parse the current JSON token value from the source as an `System.Int16` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the 16-bit integer value equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.Int16` value; otherwise, `false`.</returns>
  public bool TryGetInt16(out short value);

  /// <summary>Tries to parse the current JSON token value from the source as an `System.Int32` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the 32-bit integer value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to an `System.Int32` value; otherwise, `false`.</returns>
  public bool TryGetInt32(out int value);

  /// <summary>Tries to parse the current JSON token value from the source as an `System.Int64` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the 64-bit integer value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to an `System.Int64` value; otherwise, `false`.</returns>
  public bool TryGetInt64(out long value);

  /// <summary>Tries to parse the current JSON token value from the source as an `System.SByte` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the signed byte equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to an `System.SByte` value; otherwise, `false`.</returns>
  public bool TryGetSByte(out sbyte value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.Single` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the single-precision floating point value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to an `System.Single` value; otherwise, `false`.</returns>
  public bool TryGetSingle(out float value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.UInt16` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the unsigned 16-bit integer value equivalent of the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.UInt16` value; otherwise, `false`.</returns>
  public bool TryGetUInt16(out ushort value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.UInt32` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains unsigned 32-bit integer value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.UInt32` value; otherwise, `false`.</returns>
  public bool TryGetUInt32(out uint value);

  /// <summary>Tries to parse the current JSON token value from the source as a `System.UInt64` and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains unsigned 64-bit integer value equivalent to the current JSON number if the conversion succeeded, or 0 if the conversion failed.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token value isn't a `System.Text.Json.JsonTokenType.Number`.</exception>
  /// <returns>`true` if the entire UTF-8 encoded token value can be successfully parsed to a `System.UInt64` value; otherwise, `false`.</returns>
  public bool TryGetUInt64(out ulong value);

  /// <summary>Tries to skip the children of the current JSON token.</summary>
  /// <exception cref="T:System.Text.Json.JsonException">An invalid JSON token was encountered while skipping, according to the JSON RFC. -or - The current depth exceeds the recursive limit set by the maximum depth.</exception>
  /// <returns>`true` if there was enough data for the children to be skipped successfully; otherwise, `false`.</returns>
  public bool TrySkip();

  /// <summary>Compares the UTF-8 encoded text in a read-only byte span to the unescaped JSON token value in the source and returns a value that indicates whether they match.</summary>
  /// <param name="utf8Text">The UTF-8 encoded text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token is not a JSON string (that is, it is not `System.Text.Json.JsonTokenType.String` or `System.Text.Json.JsonTokenType.PropertyName`).</exception>
  /// <returns>`true` if the JSON token value in the source matches the UTF-8 encoded lookup text; otherwise, `false`.</returns>
  public bool ValueTextEquals(ReadOnlySpan<byte> utf8Text);

  /// <summary>Compares the text in a read-only character span to the unescaped JSON token value in the source and returns a value that indicates whether they match.</summary>
  /// <param name="text">The text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token is not a JSON string (that is, it is not `System.Text.Json.JsonTokenType.String` or `System.Text.Json.JsonTokenType.PropertyName`).</exception>
  /// <returns>`true` if the JSON token value in the source matches the lookup text; otherwise, `false`.</returns>
  public bool ValueTextEquals(ReadOnlySpan<char> text);

  /// <summary>Compares the string text to the unescaped JSON token value in the source and returns a value that indicates whether they match.</summary>
  /// <param name="text">The text to compare against.</param>
  /// <exception cref="T:System.InvalidOperationException">The JSON token is not a JSON string (that is, it is not `System.Text.Json.JsonTokenType.String` or `System.Text.Json.JsonTokenType.PropertyName`).</exception>
  /// <returns>`true` if the JSON token value in the source matches the lookup text; otherwise, `false`.</returns>
  public bool ValueTextEquals(string text);
}
