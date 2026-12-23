using System.Buffers.Text;

/// <summary>Converts between binary data and URL-safe ASCII encoded text that's represented in Base64Url characters.</summary>
public class Base64Url {

  /// <summary>Decodes the span of unicode ASCII chars represented as Base64Url into binary data.</summary>
  /// <param name="source">The input span which contains ASCII chars in Base64Url that needs to be decoded.</param>
  /// <exception cref="T:System.FormatException">`source` contains a invalid Base64Url character, more than two padding characters, or a non white space character among the padding characters.</exception>
  /// <returns>A byte array which contains the result of the decoding operation.</returns>
  public static byte[] DecodeFromChars(ReadOnlySpan<char> source);

  /// <summary>Decodes the span of unicode ASCII chars represented as Base64Url into binary data.</summary>
  /// <param name="source">The input span which contains ASCII chars in Base64Url that needs to be decoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the decoded binary data.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the encoded output.</exception>
  /// <exception cref="T:System.FormatException">`source` contains a invalid Base64Url character, more than two padding characters, or a non white space character among the padding characters.</exception>
  /// <returns>The number of bytes written into the output span. This can be used to slice the output for subsequent calls, if necessary.</returns>
  public static int DecodeFromChars(ReadOnlySpan<char> source, Span<byte> destination);

  /// <summary>Decodes the span of unicode ASCII chars represented as Base64Url into binary data.</summary>
  /// <param name="source">The input span which contains unicode ASCII chars in Base64Url that needs to be decoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the decoded binary data.</param>
  /// <param name="charsConsumed">When this method returns, contains the number of input chars consumed during the operation. This can be used to slice the input for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the output span. This can be used to slice the output for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <param name="isFinalBlock">`true` when the input span contains the entirety of data to encode; `false` when more data may follow, such as when calling in a loop. Calls with `false` should be followed up with another call where this parameter is `true` call. The default is `true`.</param>
  /// <returns>One of the enumeration values that indicates the success or failure of the operation.</returns>
  public static OperationStatus DecodeFromChars(ReadOnlySpan<char> source, Span<byte> destination, out int charsConsumed, out int bytesWritten, bool isFinalBlock = true);

  /// <summary>Decodes the span of UTF-8 encoded text represented as Base64Url into binary data.</summary>
  /// <param name="source">The input span which contains UTF-8 encoded text in Base64Url that needs to be decoded.</param>
  /// <exception cref="T:System.FormatException">`source` contains an invalid Base64Url character, more than two padding characters, or a non white space character among the padding characters.</exception>
  /// <returns>&gt;A byte array which contains the result of the decoding operation.</returns>
  public static byte[] DecodeFromUtf8(ReadOnlySpan<byte> source);

  /// <summary>Decodes the span of UTF-8 encoded text represented as Base64Url into binary data.</summary>
  /// <param name="source">The input span which contains UTF-8 encoded text in Base64Url that needs to be decoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the decoded binary data.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the encoded output.</exception>
  /// <exception cref="T:System.FormatException">`source` contains an invalid Base64Url character, more than two padding characters, or a non white space character among the padding characters.</exception>
  /// <returns>The number of bytes written into `destination`. This can be used to slice the output for subsequent calls, if necessary.</returns>
  public static int DecodeFromUtf8(ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Decodes the span of UTF-8 encoded text represented as Base64Url into binary data.</summary>
  /// <param name="source">The input span which contains UTF-8 encoded text in Base64Url that needs to be decoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the decoded binary data.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of input bytes consumed during the operation. This can be used to slice the input for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the output span. This can be used to slice the output for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <param name="isFinalBlock">`true` when the input span contains the entirety of data to encode; `false` when more data may follow, such as when calling in a loop. Calls with `false` should be followed up with another call where this parameter is `true` call. The default is `true`.</param>
  /// <returns>One of the enumeration values that indicates the success or failure of the operation.</returns>
  public static OperationStatus DecodeFromUtf8(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten, bool isFinalBlock = true);

  /// <summary>Decodes the span of UTF-8 encoded text in Base64Url into binary data, in-place. The decoded binary output is smaller than the text data contained in the input (the operation deflates the data).</summary>
  /// <param name="buffer">The input span which contains the base 64 text data that needs to be decoded.</param>
  /// <exception cref="T:System.FormatException">`buffer` contains an invalid Base64Url character, more than two padding characters, or a non white space character among the padding characters.</exception>
  /// <returns>The number of bytes written into `buffer`. This can be used to slice the output for subsequent calls, if necessary.</returns>
  public static int DecodeFromUtf8InPlace(Span<byte> buffer);

  /// <summary>Encodes the span of binary data into unicode ASCII chars represented as Base64Url.</summary>
  /// <param name="source">The input span which contains binary data that needs to be encoded.</param>
  /// <returns>A char array which contains the result of the operation, i.e. the ASCII chars in Base64Url.</returns>
  public static char[] EncodeToChars(ReadOnlySpan<byte> source);

  /// <summary>Encodes the span of binary data into Unicode ASCII chars represented as Base64Url.</summary>
  /// <param name="source">The input span which contains binary data that needs to be encoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the ASCII chars in Base64Url.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the encoded output.</exception>
  /// <returns>The number of bytes written into the destination span. This can be used to slice the output for subsequent calls, if necessary.</returns>
  public static int EncodeToChars(ReadOnlySpan<byte> source, Span<char> destination);

  /// <summary>Encodes the span of binary data into unicode ASCII chars represented as Base64Url.</summary>
  /// <param name="source">The input span which contains binary data that needs to be encoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the ASCII chars in Base64Url.</param>
  /// <param name="bytesConsumed">&gt;When this method returns, contains the number of input bytes consumed during the operation. This can be used to slice the input for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <param name="charsWritten">&gt;When this method returns, contains the number of chars written into the output span. This can be used to slice the output for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <param name="isFinalBlock">`true` when the input span contains the entirety of data to encode; `false` when more data may follow, such as when calling in a loop, subsequent calls with `false` should end with `true` call. The default is `true`.</param>
  /// <returns>One of the enumeration values that indicates the success or failure of the operation.</returns>
  public static OperationStatus EncodeToChars(ReadOnlySpan<byte> source, Span<char> destination, out int bytesConsumed, out int charsWritten, bool isFinalBlock = true);

  /// <summary>Encodes the span of binary data into Unicode string represented as Base64Url ASCII chars.</summary>
  /// <param name="source">The input span that contains binary data that needs to be encoded.</param>
  /// <returns>A string that contains the result of the operation, i.e. the ASCII string in Base64Url.</returns>
  public static string EncodeToString(ReadOnlySpan<byte> source);

  /// <summary>Encodes the span of binary data into UTF-8 encoded text represented as Base64Url.</summary>
  /// <param name="source">The input span which contains binary data that needs to be encoded.</param>
  /// <returns>The output byte array which contains the result of the operation, i.e. the UTF-8 encoded text in Base64Url.</returns>
  public static byte[] EncodeToUtf8(ReadOnlySpan<byte> source);

  /// <summary>Encodes the span of binary data into UTF-8 encoded text represented as Base64Url.</summary>
  /// <param name="source">The input span which contains binary data that needs to be encoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the UTF-8 encoded text in Base64Url.</param>
  /// <exception cref="T:System.ArgumentException">The buffer in `destination` is too small to hold the encoded output.</exception>
  /// <returns>The number of bytes written into the destination span. This can be used to slice the output for subsequent calls, if necessary.</returns>
  public static int EncodeToUtf8(ReadOnlySpan<byte> source, Span<byte> destination);

  /// <summary>Encodes the span of binary data into UTF-8 encoded text represented as Base64Url.</summary>
  /// <param name="source">The input span which contains binary data that needs to be encoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the UTF-8 encoded text in Base64Url.</param>
  /// <param name="bytesConsumed">When this method returns, contains the number of input bytes consumed during the operation. This can be used to slice the input for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the output span. This can be used to slice the output for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <param name="isFinalBlock">`true` when the input span contains the entirety of data to encode; `false` when more data may follow, such as when calling in a loop, subsequent calls with `false` should end with `true` call. The default is `true`.</param>
  /// <returns>One of the enumeration values that indicates the success or failure of the operation.</returns>
  public static OperationStatus EncodeToUtf8(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten, bool isFinalBlock = true);

  /// <summary>Returns the length (in bytes) of the result if you were to encode binary data within a byte span of size `bytesLength`.</summary>
  /// <param name="bytesLength">The size of the input span.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bytesLength` is less than 0 or greater than 1610612733.</exception>
  /// <returns>The length (in bytes) of the encoded result.</returns>
  public static int GetEncodedLength(int bytesLength);

  /// <summary>Returns the maximum length (in bytes) of the result if you were to decode base 64 encoded text from a span of size `base64Length`.</summary>
  /// <param name="base64Length">The size of the input span.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified `base64Length` is less than 0.</exception>
  /// <returns>The maximum length (in bytes) of the decoded result.</returns>
  public static int GetMaxDecodedLength(int base64Length);

  /// <summary>Validates that the specified span of UTF-8 text is comprised of valid base-64 encoded data.</summary>
  /// <param name="utf8Base64UrlText">A span of UTF-8 text to validate.</param>
  /// <returns>`true` if `utf8Base64UrlText` contains a valid, decodable sequence of base-64 encoded data; otherwise, `false`.</returns>
  public static bool IsValid(ReadOnlySpan<byte> utf8Base64UrlText);

  /// <summary>Validates that the specified span of UTF-8 text is comprised of valid base-64 encoded data.</summary>
  /// <param name="utf8Base64UrlText">A span of UTF-8 text to validate.</param>
  /// <param name="decodedLength">If the method returns `true`, the number of decoded bytes that will result from decoding the input UTF-8 text.</param>
  /// <returns>`true` if `utf8Base64UrlText` contains a valid, decodable sequence of base-64 encoded data; otherwise, `false`.</returns>
  public static bool IsValid(ReadOnlySpan<byte> utf8Base64UrlText, out int decodedLength);

  /// <summary>Validates that the specified span of text is comprised of valid base-64 encoded data.</summary>
  /// <param name="base64UrlText">A span of text to validate.</param>
  /// <returns>`true` if `base64UrlText` contains a valid, decodable sequence of base-64 encoded data; otherwise, `false`.</returns>
  public static bool IsValid(ReadOnlySpan<char> base64UrlText);

  /// <summary>Validates that the specified span of text is comprised of valid base-64 encoded data.</summary>
  /// <param name="base64UrlText">A span of text to validate.</param>
  /// <param name="decodedLength">If the method returns `true`, the number of decoded bytes that will result from decoding the input text.</param>
  /// <returns>`true` if `base64UrlText` contains a valid, decodable sequence of base-64 encoded data; otherwise, `false`.</returns>
  public static bool IsValid(ReadOnlySpan<char> base64UrlText, out int decodedLength);

  /// <summary>Decodes the span of Unicode ASCII chars represented as Base64Url into binary data.</summary>
  /// <param name="source">The input span which contains ASCII chars in Base64Url that needs to be decoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the decoded binary data.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the output span. This can be used to slice the output for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.FormatException">`source` contains an invalid Base64Url character, more than two padding characters, or a non white space character among the padding characters.</exception>
  /// <returns>`true` if bytes decoded successfully; `false` if `destination` is too small.</returns>
  public static bool TryDecodeFromChars(ReadOnlySpan<char> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Decodes the span of UTF-8 encoded text represented as Base64Url into binary data.</summary>
  /// <param name="source">The input span which contains UTF-8 encoded text in Base64Url that needs to be decoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the decoded binary data.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the output span. This can be used to slice the output for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.FormatException">`source` contains an invalid Base64Url character, more than two padding characters, or a non white space character among the padding characters.</exception>
  /// <returns>`true` if bytes decoded successfully; `false` if `destination` is too small.</returns>
  public static bool TryDecodeFromUtf8(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Encodes the span of binary data into Unicode ASCII chars represented as Base64Url.</summary>
  /// <param name="source">The input span which contains binary data that needs to be encoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the ASCII chars in Base64Url.</param>
  /// <param name="charsWritten">When this method returns, contains the number of chars written into the output span. This can be used to slice the output for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if chars encoded successfully; `false` if `destination` is too small.</returns>
  public static bool TryEncodeToChars(ReadOnlySpan<byte> source, Span<char> destination, out int charsWritten);

  /// <summary>Encodes the span of binary data into UTF-8 encoded chars represented as Base64Url.</summary>
  /// <param name="source">The input span which contains binary data that needs to be encoded.</param>
  /// <param name="destination">The output span which contains the result of the operation, i.e. the UTF-8 encoded text in Base64Url.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of chars written into the output span. This can be used to slice the output for subsequent calls, if necessary. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if bytes encoded successfully; `false` if `destination` is too small.</returns>
  public static bool TryEncodeToUtf8(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Encodes the span of binary data (in-place) into UTF-8 encoded text represented as base 64. The encoded text output is larger than the binary data contained in the input (the operation inflates the data).</summary>
  /// <param name="buffer">The input span which contains binary data that needs to be encoded. It needs to be large enough to fit the result of the operation.</param>
  /// <param name="dataLength">The amount of binary data contained within the buffer that needs to be encoded (and needs to be smaller than the buffer length).</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes written into the buffer. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if bytes encoded successfully; `false` if `buffer` is too small to fit the result.</returns>
  public static bool TryEncodeToUtf8InPlace(Span<byte> buffer, int dataLength, out int bytesWritten);
}
