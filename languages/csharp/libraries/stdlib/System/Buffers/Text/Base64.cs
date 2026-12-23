using System.Buffers.Text;

/// <summary>Converts between binary data and UTF-8 encoded text that is represented in base 64.</summary>
public class Base64 {

  /// <summary>Call `Base64.DecodeFromChars(source)` to obtain a `byte[]` value.</summary>
  public static byte[] DecodeFromChars(ReadOnlySpan<char> source);

  /// <summary>Call `Base64.DecodeFromChars(source, destination)` to obtain a `int` value.</summary>
  public static int DecodeFromChars(ReadOnlySpan<char> source, Span<byte> destination);

  /// <summary>Call `Base64.DecodeFromChars(source, destination, charsConsumed, bytesWritten, isFinalBlock)` to obtain a `OperationStatus` value.</summary>
  public static OperationStatus DecodeFromChars(ReadOnlySpan<char> source, Span<byte> destination, out int charsConsumed, out int bytesWritten, bool isFinalBlock = true);

  /// <summary>Call `Base64.DecodeFromUtf8(source)` to obtain a `byte[]` value.</summary>
  public static byte[] DecodeFromUtf8(ReadOnlySpan<byte> source);

  /// <summary>Call `Base64.DecodeFromUtf8(source, destination)` to obtain a `int` value.</summary>
  public static int DecodeFromUtf8(ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Decodes the span of UTF-8 encoded text represented as base 64 into binary data. If the input is not a multiple of 4, it will decode as much as it can, to the closest multiple of 4.</summary>
  /// <param name="utf8">The input span that contains UTF-8 encoded text in base 64 that needs to be decoded.</param>
  /// <param name="bytes">The output span that contains the result of the operation, that is, the decoded binary data.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of input bytes consumed during the operation. This can be used to slice the input for subsequent calls, if necessary.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the output span. This can be used to slice the output for subsequent calls, if necessary.</param>
  /// <param name="isFinalBlock">`true` (default) to indicate that the input span contains the entire data to decode. `false` to indicate that the input span contains partial data with more data to follow.</param>
  /// <returns>One of the enumeration values that indicates the status of the decoding operation.</returns>
  public static OperationStatus DecodeFromUtf8(ReadOnlySpan<byte> utf8, Span<byte> bytes, out int bytesConsumed, out int bytesWritten, bool isFinalBlock = true);

  /// <summary>Decodes the span of UTF-8 encoded text in base 64 (in-place) into binary data. The decoded binary output is smaller than the text data contained in the input (the operation deflates the data). If the input is not a multiple of 4, the method will not decode any data.</summary>
  /// <param name="buffer">The input span that contains the base-64 text data that needs to be decoded.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the buffer.</param>
  /// <returns>One of the enumeration values that indicates the status of the decoding operation.</returns>
  public static OperationStatus DecodeFromUtf8InPlace(Span<byte> buffer, out int bytesWritten);

  /// <summary>Call `Base64.EncodeToChars(source)` to obtain a `char[]` value.</summary>
  public static char[] EncodeToChars(ReadOnlySpan<byte> source);

  /// <summary>Call `Base64.EncodeToChars(source, destination)` to obtain a `int` value.</summary>
  public static int EncodeToChars(ReadOnlySpan<byte> source, Span<char> destination);

  /// <summary>Call `Base64.EncodeToChars(source, destination, bytesConsumed, charsWritten, isFinalBlock)` to obtain a `OperationStatus` value.</summary>
  public static OperationStatus EncodeToChars(ReadOnlySpan<byte> source, Span<char> destination, out int bytesConsumed, out int charsWritten, bool isFinalBlock = true);

  /// <summary>Call `Base64.EncodeToString(source)` to obtain a `string` value.</summary>
  public static string EncodeToString(ReadOnlySpan<byte> source);

  /// <summary>Call `Base64.EncodeToUtf8(source)` to obtain a `byte[]` value.</summary>
  public static byte[] EncodeToUtf8(ReadOnlySpan<byte> source);

  /// <summary>Call `Base64.EncodeToUtf8(source, destination)` to obtain a `int` value.</summary>
  public static int EncodeToUtf8(ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Encodes the span of binary data into UTF-8 encoded text represented as base 64.</summary>
  /// <param name="bytes">The input span that contains binary data that needs to be encoded.</param>
  /// <param name="utf8">The output span that contains the result of the operation, that is, the UTF-8 encoded text in base 64.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of input bytes consumed during the operation. This can be used to slice the input for subsequent calls, if necessary.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the output span. This can be used to slice the output for subsequent calls, if necessary.</param>
  /// <param name="isFinalBlock">`true` (the default) to indicate that the input span contains the entire data to encode. `false` to indicate that the input span contains partial data with more data to follow.</param>
  /// <returns>One of the enumeration values that indicates the status of the encoding operation.</returns>
  public static OperationStatus EncodeToUtf8(ReadOnlySpan<byte> bytes, Span<byte> utf8, out int bytesConsumed, out int bytesWritten, bool isFinalBlock = true);

  /// <summary>Encodes the span of binary data (in-place) into UTF-8 encoded text represented as base 64. The encoded text output is larger than the binary data contained in the input (the operation inflates the data).</summary>
  /// <param name="buffer">The input span that contains binary data that needs to be encoded. Because the method performs an in-place conversion, it needs to be large enough to store the result of the operation.</param>
  /// <param name="dataLength">The number of bytes of binary data contained within the buffer that needs to be encoded. This value must be smaller than the buffer length.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the buffer.</param>
  /// <returns>One of the enumeration values that indicates the status of the encoding operation.</returns>
  public static OperationStatus EncodeToUtf8InPlace(Span<byte> buffer, int dataLength, out int bytesWritten);

  /// <summary>Call `Base64.GetEncodedLength(bytesLength)` to obtain a `int` value.</summary>
  public static int GetEncodedLength(int bytesLength);

  /// <summary>Returns the maximum length (in bytes) of the result if you were to decode base-64 encoded text within a byte span with the specified length.</summary>
  /// <param name="length">The size of the byte span.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is less than 0.</exception>
  /// <returns>The maximum length (in bytes) of the result.</returns>
  public static int GetMaxDecodedFromUtf8Length(int length);

  /// <summary>Call `Base64.GetMaxDecodedLength(base64Length)` to obtain a `int` value.</summary>
  public static int GetMaxDecodedLength(int base64Length);

  /// <summary>Returns the maximum length (in bytes) of the result if you were to encode binary data within a byte span with the specified length.</summary>
  /// <param name="length">The size of the byte span.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is less than 0 or larger than 1610612733 (since encode inflates the data by 4/3).</exception>
  /// <returns>The maximum length (in bytes) of the result.</returns>
  public static int GetMaxEncodedToUtf8Length(int length);

  /// <summary>Validates that the specified span of UTF-8 text is comprised of valid base-64 encoded data.</summary>
  /// <param name="base64TextUtf8">A span of UTF-8 text to validate.</param>
  /// <returns>`true` if `base64TextUtf8` contains a valid, decodable sequence of base-64 encoded data; otherwise, `false`.</returns>
  public static bool IsValid(ReadOnlySpan<byte> base64TextUtf8);

  /// <summary>Validates that the specified span of UTF-8 text is comprised of valid base-64 encoded data.</summary>
  /// <param name="base64TextUtf8">A span of UTF-8 text to validate.</param>
  /// <param name="decodedLength">If the method returns `true`, the number of decoded bytes that will result from decoding the input UTF-8 text.</param>
  /// <returns>`true` if `base64TextUtf8` contains a valid, decodable sequence of base-64 encoded data; otherwise, `false`.</returns>
  public static bool IsValid(ReadOnlySpan<byte> base64TextUtf8, out int decodedLength);

  /// <summary>Validates that the specified span of text is comprised of valid base-64 encoded data.</summary>
  /// <param name="base64Text">A span of text to validate.</param>
  /// <returns>`true` if `base64Text` contains a valid, decodable sequence of base-64 encoded data; otherwise, `false`.</returns>
  public static bool IsValid(ReadOnlySpan<char> base64Text);

  /// <summary>Validates that the specified span of text is comprised of valid base-64 encoded data.</summary>
  /// <param name="base64Text">A span of text to validate.</param>
  /// <param name="decodedLength">If the method returns `true`, the number of decoded bytes that will result from decoding the input text.</param>
  /// <returns>`true` if `base64Text` contains a valid, decodable sequence of base-64 encoded data; otherwise, `false`.</returns>
  public static bool IsValid(ReadOnlySpan<char> base64Text, out int decodedLength);

  /// <summary>Call `Base64.TryDecodeFromChars(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryDecodeFromChars(ReadOnlySpan<char> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `Base64.TryDecodeFromUtf8(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryDecodeFromUtf8(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `Base64.TryEncodeToChars(source, destination, charsWritten)` to obtain a `bool` value.</summary>
  public static bool TryEncodeToChars(ReadOnlySpan<byte> source, Span<char> destination, out int charsWritten);

  /// <summary>Call `Base64.TryEncodeToUtf8(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryEncodeToUtf8(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `Base64.TryEncodeToUtf8InPlace(buffer, dataLength, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryEncodeToUtf8InPlace(Span<byte> buffer, int dataLength, out int bytesWritten);
}
