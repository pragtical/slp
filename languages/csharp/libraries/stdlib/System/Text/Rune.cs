using System.Text;

/// <summary>Represents a Unicode scalar value ([ U+0000..U+D7FF ], inclusive; or [ U+E000..U+10FFFF ], inclusive).</summary>
public struct Rune {

  /// <summary>Gets a value that indicates whether the scalar value associated with this `System.Text.Rune` is within the ASCII encoding range.</summary>
  /// <returns>`true` if the scalar value associated is within the ASCII encoding range ([ U+0000..U+007F ]) and therefore representable by a single UTF-8 code unit; otherwise, `false`.</returns>
  public bool IsAscii { get; }

  /// <summary>Gets a value that indicates whether the scalar value associated with this `System.Text.Rune` is within the BMP encoding range.</summary>
  /// <returns>`true` if the scalar value associated is within the BMP encoding range ([ U+0000..U+FFFF ]) and therefore representable by a single UTF-16 code unit; otherwise, `false`.</returns>
  public bool IsBmp { get; }

  /// <summary>Gets the Unicode plane (0 to 16, inclusive) that contains this scalar.</summary>
  /// <returns>The Unicode plane (0 to 16, inclusive) that contains this scalar.</returns>
  public int Plane { get; }

  /// <summary>Gets a `System.Text.Rune` instance that represents the Unicode replacement character U+FFFD.</summary>
  /// <returns>A `System.Text.Rune` instance that represents the Unicode replacement character U+FFFD.</returns>
  public static Rune ReplacementChar { get; }

  /// <summary>Gets the length in code units (`System.Char`) of the UTF-16 sequence required to represent this scalar value.</summary>
  /// <returns>The length in code units (`System.Char`) of the UTF-16 sequence required to represent this scalar value.</returns>
  public int Utf16SequenceLength { get; }

  /// <summary>Gets the length in code units of the UTF-8 sequence required to represent this scalar value.</summary>
  /// <returns>The length in code units of the UTF-8 sequence required to represent this scalar value.</returns>
  public int Utf8SequenceLength { get; }

  /// <summary>Gets the Unicode scalar value as an integer.</summary>
  /// <returns>The Unicode scalar value as an integer.</returns>
  public int Value { get; }

  /// <summary>Creates a `System.Text.Rune` from the provided UTF-16 code unit.</summary>
  /// <param name="ch">A UTF-16 code unit.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`ch` represents a UTF-16 surrogate code point (U+D800..U+DFFF, inclusive).</exception>
  public Rune(char ch);

  /// <summary>Creates a `System.Text.Rune` from the provided UTF-16 surrogate pair.</summary>
  /// <param name="highSurrogate">The high surrogate of the surrogate pair.</param>
  /// <param name="lowSurrogate">The low surrogate of the surrogate pair.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`highSurrogate` does not represent a UTF-16 high surrogate code point. -or- `lowSurrogate` does not represent a UTF-16 low surrogate code point.</exception>
  public Rune(char highSurrogate, char lowSurrogate);

  /// <summary>Creates a `System.Text.Rune` from the specified 32-bit integer that represents a Unicode scalar value.</summary>
  /// <param name="value">A Unicode scalar value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` does not represent a Unicode scalar value.</exception>
  public Rune(int value);

  /// <summary>Creates a `System.Text.Rune` from the specified 32-bit unsigned integer that represents a Unicode scalar value.</summary>
  /// <param name="value">A Unicode scalar value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` does not represent a Unicode scalar value.</exception>
  public Rune(uint value);

  /// <summary>Compares the current instance to the specified `System.Text.Rune` instance.</summary>
  /// <param name="other">The instance to compare with the current instance.</param>
  /// <returns>A signed integer indicating the position of this instance in the sort order in relation to `other`: ``- Less than zero: This instance precedes `other`. ``- Zero: The instance has the same position in the sort order as `other`. ``- Greater than zero: This instance follows `other`.</returns>
  public int CompareTo(Rune other);

  /// <summary>Decodes the `System.Text.Rune` at the beginning of the provided UTF-16 source buffer.</summary>
  /// <param name="source">A read-only UTF-16 character span.</param>
  /// <param name="result">When this method returns, the decoded rune.</param>
  /// <param name="charsConsumed">When this method returns, the number of characters read to create the rune.</param>
  /// <returns>`System.Buffers.OperationStatus.Done` if the source buffer begins with a valid UTF-16 encoded scalar value. `result` then contains the decoded `System.Text.Rune`, and `charsConsumed` contains the number of `System.Char` values used in the input buffer to encode the `System.Text.Rune`. `System.Buffers.OperationStatus.NeedMoreData` if the source buffer is empty or contains only a standalone UTF-16 high surrogate character. `result` then contains `System.Text.Rune.ReplacementChar`, and `charsConsumed` contains the length of the input buffer. `System.Buffers.OperationStatus.InvalidData` if the source buffer begins with an ill-formed UTF-16 encoded scalar value. `result` then contains `System.Text.Rune.ReplacementChar`, and `charsConsumed` contains the number of `System.Char` values used to encode the ill-formed sequence. .</returns>
  public static OperationStatus DecodeFromUtf16(ReadOnlySpan<char> source, out Rune result, out int charsConsumed);

  /// <summary>Decodes the `System.Text.Rune` at the beginning of the provided UTF-8 source buffer.</summary>
  /// <param name="source">A read-only UTF-8 encoded byte span.</param>
  /// <param name="result">When this method returns, the decoded rune.</param>
  /// <param name="bytesConsumed">When this method returns, the number of bytes read to create the rune.</param>
  /// <returns>`System.Buffers.OperationStatus.Done` if the source buffer begins with a valid UTF-8 encoded scalar value. `result` then contains the decoded `System.Text.Rune`, and `bytesConsumed` contains the number of `System.Byte` values used in the input buffer to encode the `System.Text.Rune`. `System.Buffers.OperationStatus.NeedMoreData` if the source buffer is empty or contains only a standalone UTF-8 high surrogate character. `result` then contains `System.Text.Rune.ReplacementChar`, and `bytesConsumed` contains the length of the input buffer. `System.Buffers.OperationStatus.InvalidData` if the source buffer begins with an ill-formed UTF-8 encoded scalar value. `result` then contains `System.Text.Rune.ReplacementChar`, and `bytesConsumed` contains the number of `System.Byte` values used in the input buffer to encode the ill-formed sequence. .</returns>
  public static OperationStatus DecodeFromUtf8(ReadOnlySpan<byte> source, out Rune result, out int bytesConsumed);

  /// <summary>Decodes the `System.Text.Rune` at the end of the provided UTF-16 source buffer.</summary>
  /// <param name="source">A read-only UTF-16 encoded character span.</param>
  /// <param name="result">When this method returns, the decoded rune.</param>
  /// <param name="charsConsumed">When this method returns, the number of bytes read to create the rune.</param>
  /// <returns>`System.Buffers.OperationStatus.Done` if the source buffer begins with a valid UTF-16 encoded scalar value. `result` then contains the decoded `System.Text.Rune`, and `charsConsumed` contains the number of `System.Char` values used in the input buffer to encode the `System.Text.Rune`. `System.Buffers.OperationStatus.NeedMoreData` if the source buffer is empty or contains only a standalone UTF-16 high surrogate character. `result` then contains `System.Text.Rune.ReplacementChar`, and `charsConsumed` contains the length of the input buffer. `System.Buffers.OperationStatus.InvalidData` if the source buffer begins with an ill-formed UTF-16 encoded scalar value. `result` then contains `System.Text.Rune.ReplacementChar`, and `charsConsumed` contains the number of `System.Char` values used to encode the ill-formed sequence. .</returns>
  public static OperationStatus DecodeLastFromUtf16(ReadOnlySpan<char> source, out Rune result, out int charsConsumed);

  /// <summary>Decodes the `System.Text.Rune` at the end of the provided UTF-8 source buffer.</summary>
  /// <param name="source">A read-only UTF-8 encoded byte span.</param>
  /// <param name="value">When this method returns, the decoded rune.</param>
  /// <param name="bytesConsumed">When this method returns, the number of bytes read to create the rune.</param>
  /// <returns>`System.Buffers.OperationStatus.Done` if the source buffer ends with a valid UTF-8 encoded scalar value. `value` then contains the decoded `System.Text.Rune`, and `bytesConsumed` contains the number of `System.Byte` values used in the input buffer to encode the `System.Text.Rune`. `System.Buffers.OperationStatus.NeedMoreData` if the source buffer is empty or contains only a standalone UTF-8 high surrogate character. `value` then contains `System.Text.Rune.ReplacementChar`, and `bytesConsumed` contains the length of the input buffer. `System.Buffers.OperationStatus.InvalidData` if the source buffer ends with an ill-formed UTF-8 encoded scalar value. `value` then contains `System.Text.Rune.ReplacementChar`, and `bytesConsumed` contains the number of `System.Byte` values used in the input buffer to encode the ill-formed sequence.</returns>
  public static OperationStatus DecodeLastFromUtf8(ReadOnlySpan<byte> source, out Rune value, out int bytesConsumed);

  /// <summary>Encodes this `System.Text.Rune` to a UTF-16 destination buffer.</summary>
  /// <param name="destination">The buffer to which to write this value as UTF-16.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is not large enough to hold the output.</exception>
  /// <returns>The number of `System.Char` values written to `destination`.</returns>
  public int EncodeToUtf16(Span<char> destination);

  /// <summary>Encodes this `System.Text.Rune` to a UTF-8 destination buffer.</summary>
  /// <param name="destination">The buffer to which to write this value as UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is not large enough to hold the output.</exception>
  /// <returns>The number of `System.Byte` values written to `destination`.</returns>
  public int EncodeToUtf8(Span<byte> destination);

  /// <summary>Returns a value that indicates whether the current instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if `obj` is of type `System.Text.Rune` and is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value that indicates whether the current instance and a specified rune are equal.</summary>
  /// <param name="other">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `other` are equal; otherwise, `false`.</returns>
  public bool Equals(Rune other);

  /// <summary>Call `Equals(other, comparisonType)` to obtain a `bool` value.</summary>
  public bool Equals(Rune other, StringComparison comparisonType);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Gets the numeric value associated with the specified rune.</summary>
  /// <param name="value">The rune for which to get the numeric value.</param>
  /// <returns>The numeric value associated with `value`, or -1 if `value` doesn't represent a numeric character.</returns>
  public static double GetNumericValue(Rune value);

  /// <summary>Gets the `System.Text.Rune` that begins at a specified position in a string.</summary>
  /// <param name="input">The string from which to create the rune.</param>
  /// <param name="index">The starting position in `input` at which to create the rune.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`index` does not reference the start of a valid scalar value in `input`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of `input`.</exception>
  /// <returns>The rune obtained from `input` at the specified `index`.</returns>
  public static Rune GetRuneAt(string input, int index);

  /// <summary>Gets the Unicode category associated with the specified rune.</summary>
  /// <param name="value">The rune for which to get the Unicode category.</param>
  /// <returns>The Unicode category associated with `value`.</returns>
  public static UnicodeCategory GetUnicodeCategory(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a control character.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a control character; otherwise, `false`.</returns>
  public static bool IsControl(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a decimal digit.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a decimal digit; otherwise, `false`.</returns>
  public static bool IsDigit(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a letter.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a letter; otherwise, `false`.</returns>
  public static bool IsLetter(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a letter or a decimal digit.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a letter or a decimal digit; otherwise, `false`.</returns>
  public static bool IsLetterOrDigit(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a lowercase letter.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a lowercase letter; otherwise, `false`.</returns>
  public static bool IsLower(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a number.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a number; otherwise, `false`.</returns>
  public static bool IsNumber(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a punctuation mark.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a punctuation mark; otherwise, `false`.</returns>
  public static bool IsPunctuation(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a separator character.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a separator character; otherwise, `false`.</returns>
  public static bool IsSeparator(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a symbol character.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a symbol character; otherwise, `false`.</returns>
  public static bool IsSymbol(Rune value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as an uppercase letter.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is an uppercase letter; otherwise,`false`.</returns>
  public static bool IsUpper(Rune value);

  /// <summary>Returns a value that indicates whether a 32-bit signed integer represents a valid Unicode scalar value; that is, it is in the range [ U+0000..U+D7FF ], inclusive; or [ U+E000..U+10FFFF ], inclusive.</summary>
  /// <param name="value">The Unicode scalar value.</param>
  /// <returns>`true` if `value` is a valid Unicode scalar value; otherwise, `false`.</returns>
  public static bool IsValid(int value);

  /// <summary>Returns a value that indicates whether a 32-bit unsigned integer represents a valid Unicode scalar value; that is, it is in the range [ U+0000..U+D7FF ], inclusive, or [ U+E000..U+10FFFF ], inclusive.</summary>
  /// <param name="value">The Unicode scalar value.</param>
  /// <returns>`true` if `value` is a valid Unicode scalar value; otherwise, `false`.</returns>
  public static bool IsValid(uint value);

  /// <summary>Returns a value that indicates whether the specified rune is categorized as a white space character.</summary>
  /// <param name="value">The rune to evaluate.</param>
  /// <returns>`true` if `value` is a white space character; otherwise, `false`.</returns>
  public static bool IsWhiteSpace(Rune value);

  /// <summary>Returns a copy of the specified `System.Text.Rune` converted to lowercase, using the casing rules of the specified culture.</summary>
  /// <param name="value">The 32-bit Unicode character to convert.</param>
  /// <param name="culture">An object that supplies culture-specific casing rules.</param>
  /// <returns>The lowercase equivalent of `value`.</returns>
  public static Rune ToLower(Rune value, CultureInfo culture);

  /// <summary>Returns a copy of the specified `System.Text.Rune` converted to lowercase using the casing rules of the invariant culture.</summary>
  /// <param name="value">The 32-bit Unicode character to convert.</param>
  /// <returns>The lowercase equivalent of `value`.</returns>
  public static Rune ToLowerInvariant(Rune value);

  /// <summary>Call `Rune.ToLowerOrdinal(value)` to obtain a `Rune` value.</summary>
  public static Rune ToLowerOrdinal(Rune value);

  /// <summary>Returns the string representation of this `System.Text.Rune` instance.</summary>
  /// <returns>The string representation of this rune.</returns>
  public string ToString();

  /// <summary>Returns a copy of the specified `System.Text.Rune` converted to uppercase, using the casing rules of the specified culture.</summary>
  /// <param name="value">The 32-bit Unicode character to convert.</param>
  /// <param name="culture">An object that supplies culture-specific casing rules.</param>
  /// <returns>The uppercase equivalent of `value`.</returns>
  public static Rune ToUpper(Rune value, CultureInfo culture);

  /// <summary>Returns a copy of the specified `System.Text.Rune` converted to uppercase using the casing rules of the invariant culture.</summary>
  /// <param name="value">The 32-bit Unicode character to convert.</param>
  /// <returns>The uppercase equivalent of `value`.</returns>
  public static Rune ToUpperInvariant(Rune value);

  /// <summary>Call `Rune.ToUpperOrdinal(value)` to obtain a `Rune` value.</summary>
  public static Rune ToUpperOrdinal(Rune value);

  /// <summary>Attempts to create a `System.Text.Rune` from the specified UTF-16 surrogate pair and returns a value that indicates whether the operation was successful.</summary>
  /// <param name="highSurrogate">The high surrogate of the surrogate pair.</param>
  /// <param name="lowSurrogate">The low surrogate of the surrogate pair.</param>
  /// <param name="result">The rune that corresponds to the specified surrogate pair.</param>
  /// <returns>`true` if the operation succeeded; `false` if the input values don't represent a well-formed UTF-16 surrogate pair.</returns>
  public static bool TryCreate(char highSurrogate, char lowSurrogate, out Rune result);

  /// <summary>Attempts to create a `System.Text.Rune` from a specified character and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="ch">The character from which to create the rune.</param>
  /// <param name="result">When this method returns, the rune that corresponds to `ch`.</param>
  /// <returns>`true` if the method succeeded; otherwise, `false`.</returns>
  public static bool TryCreate(char ch, out Rune result);

  /// <summary>Attempts to create a `System.Text.Rune` from a specified signed integer that represents a Unicode scalar value.</summary>
  /// <param name="value">The Unicode scalar value.</param>
  /// <param name="result">When this method returns, the rune that corresponds to `value`.</param>
  /// <returns>`true` if the method succeeded; otherwise, `false`.</returns>
  public static bool TryCreate(int value, out Rune result);

  /// <summary>Attempts to create a `System.Text.Rune` from the specified 32-bit unsigned integer that represents a Unicode scalar value.</summary>
  /// <param name="value">The Unicode scalar value.</param>
  /// <param name="result">When this method returns, the rune that corresponds to `value`.</param>
  /// <returns>`true` if the method succeeded; otherwise, `false`.</returns>
  public static bool TryCreate(uint value, out Rune result);

  /// <summary>Encodes this `System.Text.Rune` to a UTF-16 encoded destination buffer.</summary>
  /// <param name="destination">The buffer to which to write this value as UTF-16 encoded value.</param>
  /// <param name="charsWritten">The number of `System.Char` values written to `destination`, or 0 if the destination buffer is not large enough to contain the output.</param>
  /// <returns>`true` if the value was written to the buffer; otherwise, `false`.</returns>
  public bool TryEncodeToUtf16(Span<char> destination, out int charsWritten);

  /// <summary>Encodes this `System.Text.Rune` to a UTF-8 encoded destination buffer.</summary>
  /// <param name="destination">The buffer to which to write the UTF-8 encoded value.</param>
  /// <param name="bytesWritten">The number of `System.Byte` values written to `destination`, or 0 if the destination buffer is not large enough to contain the output.</param>
  /// <returns>`true` if the value was written to the buffer; otherwise, `false`.</returns>
  public bool TryEncodeToUtf8(Span<byte> destination, out int bytesWritten);

  /// <summary>Attempts to get the `System.Text.Rune` that begins at a specified position in a string, and return a value that indicates whether the operation succeeded.</summary>
  /// <param name="input">The string from which to extract the rune.</param>
  /// <param name="index">The zero-based index from which to extract the rune.</param>
  /// <param name="value">When this method returns, the decoded rune.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is out of the range of `input`.</exception>
  /// <returns>`true` if a scalar value was successfully extracted from the specified index; `false` if a value could not be extracted because of invalid data.</returns>
  public static bool TryGetRuneAt(string input, int index, out Rune value);
}
