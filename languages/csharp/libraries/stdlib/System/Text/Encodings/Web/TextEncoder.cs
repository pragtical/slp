using System.Text.Encodings.Web;

/// <summary>The base class of web encoders.</summary>
public class TextEncoder {

  /// <summary>Gets the maximum number of characters that this encoder can generate for each input code point.</summary>
  /// <returns>The maximum number of characters.</returns>
  public int MaxOutputCharactersPerInputCharacter { get; }

  /// <summary>Encodes characters from an array and writes them to a `System.IO.TextWriter` object.</summary>
  /// <param name="output">The stream to which to write the encoded text.</param>
  /// <param name="value">The array of characters to encode.</param>
  /// <param name="startIndex">The array index of the first character to encode.</param>
  /// <param name="characterCount">The number of characters in the array to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Text.Encodings.Web.TextEncoder.TryEncodeUnicodeScalar(System.Int32,System.Char*,System.Int32,System.Int32@)` method failed. The encoder does not implement `System.Text.Encodings.Web.TextEncoder.MaxOutputCharactersPerInputCharacter` correctly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is out of range.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`characterCount` is out of range.</exception>
  public void Encode(TextWriter output, char[] value, int startIndex, int characterCount);

  /// <summary>Encodes the specified string to a `System.IO.TextWriter` object.</summary>
  /// <param name="output">The stream to which to write the encoded text.</param>
  /// <param name="value">The string to encode.</param>
  public void Encode(TextWriter output, string value);

  /// <summary>Encodes a substring and writes it to a `System.IO.TextWriter` object.</summary>
  /// <param name="output">The stream to which to write the encoded text.</param>
  /// <param name="value">The string whose substring is to be encoded.</param>
  /// <param name="startIndex">The index where the substring starts.</param>
  /// <param name="characterCount">The number of characters in the substring.</param>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Text.Encodings.Web.TextEncoder.TryEncodeUnicodeScalar(System.Int32,System.Char*,System.Int32,System.Int32@)` method failed. The encoder does not implement `System.Text.Encodings.Web.TextEncoder.MaxOutputCharactersPerInputCharacter` correctly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is out of range.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`characterCount` is out of range.</exception>
  public void Encode(TextWriter output, string value, int startIndex, int characterCount);

  /// <summary>Encodes the supplied characters.</summary>
  /// <param name="source">A source buffer containing the characters to encode.</param>
  /// <param name="destination">The destination buffer to which the encoded form of `source` will be written.</param>
  /// <param name="charsConsumed">The number of characters consumed from the `source` buffer.</param>
  /// <param name="charsWritten">The number of characters written to the `destination` buffer.</param>
  /// <param name="isFinalBlock">`true` to indicate there is no further source data that needs to be encoded; otherwise, `false`.</param>
  /// <returns>An enumeration value that describes the result of the encoding operation.</returns>
  public OperationStatus Encode(ReadOnlySpan<char> source, Span<char> destination, out int charsConsumed, out int charsWritten, bool isFinalBlock = true);

  /// <summary>Encodes the supplied string and returns the encoded text as a new string.</summary>
  /// <param name="value">The string to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Text.Encodings.Web.TextEncoder.TryEncodeUnicodeScalar(System.Int32,System.Char*,System.Int32,System.Int32@)` method failed. The encoder does not implement `System.Text.Encodings.Web.TextEncoder.MaxOutputCharactersPerInputCharacter` correctly.</exception>
  /// <returns>The encoded string.</returns>
  public string Encode(string value);

  /// <summary>Encodes the supplied UTF-8 text.</summary>
  /// <param name="utf8Source">A source buffer containing the UTF-8 text to encode.</param>
  /// <param name="utf8Destination">The destination buffer to which the encoded form of `utf8Source` will be written.</param>
  /// <param name="bytesConsumed">The number of bytes consumed from the `utf8Source` buffer.</param>
  /// <param name="bytesWritten">The number of bytes written to the `utf8Destination` buffer.</param>
  /// <param name="isFinalBlock">`true` to indicate there is no further source data that needs to be encoded; otherwise, `false`.</param>
  /// <returns>A status code that describes the result of the encoding operation.</returns>
  public OperationStatus EncodeUtf8(ReadOnlySpan<byte> utf8Source, Span<byte> utf8Destination, out int bytesConsumed, out int bytesWritten, bool isFinalBlock = true);

  /// <summary>Finds the index of the first character to encode.</summary>
  /// <param name="text">The text buffer to search.</param>
  /// <param name="textLength">The number of characters in `text`.</param>
  /// <returns>The index of the first character to encode.</returns>
  public int FindFirstCharacterToEncode(char* text, int textLength);

  /// <summary>Finds the first element in a UTF-8 text input buffer that would be escaped by the current encoder instance.</summary>
  /// <param name="utf8Text">The UTF-8 text input buffer to search.</param>
  /// <returns>The index of the first element in `utf8Text` that would be escaped by the current encoder instance, or -1 if no data in `utf8Text` requires escaping.</returns>
  public int FindFirstCharacterToEncodeUtf8(ReadOnlySpan<byte> utf8Text);

  /// <summary>Encodes a Unicode scalar value and writes it to a buffer.</summary>
  /// <param name="unicodeScalar">A Unicode scalar value.</param>
  /// <param name="buffer">A pointer to the buffer to which to write the encoded text.</param>
  /// <param name="bufferLength">The length of the destination `buffer` in characters.</param>
  /// <param name="numberOfCharactersWritten">When the method returns, indicates the number of characters written to the `buffer`.</param>
  /// <returns>`false` if `bufferLength` is too small to fit the encoded text; otherwise, returns `true`.</returns>
  public bool TryEncodeUnicodeScalar(int unicodeScalar, char* buffer, int bufferLength, out int numberOfCharactersWritten);

  /// <summary>Determines if a given Unicode scalar value will be encoded.</summary>
  /// <param name="unicodeScalar">A Unicode scalar value.</param>
  /// <returns>`true` if the `unicodeScalar` value will be encoded by this encoder; otherwise, returns `false`.</returns>
  public bool WillEncode(int unicodeScalar);
}
