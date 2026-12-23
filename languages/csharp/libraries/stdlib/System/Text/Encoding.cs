using System.Text;

/// <summary>Represents a character encoding.</summary>
public class Encoding {

  /// <summary>Gets an encoding for the ASCII (7-bit) character set.</summary>
  /// <returns>An encoding for the ASCII (7-bit) character set.</returns>
  public static Encoding ASCII { get; }

  /// <summary>Gets an encoding for the UTF-16 format that uses the big endian byte order.</summary>
  /// <returns>An encoding object for the UTF-16 format that uses the big endian byte order.</returns>
  public static Encoding BigEndianUnicode { get; }

  /// <summary>When overridden in a derived class, gets a name for the current encoding that can be used with mail agent body tags.</summary>
  /// <returns>A name for the current `System.Text.Encoding` that can be used with mail agent body tags. -or- An empty string (""), if the current `System.Text.Encoding` cannot be used.</returns>
  public string BodyName { get; }

  /// <summary>When overridden in a derived class, gets the code page identifier of the current `System.Text.Encoding`.</summary>
  /// <returns>The code page identifier of the current `System.Text.Encoding`.</returns>
  public int CodePage { get; }

  /// <summary>Gets or sets the `System.Text.DecoderFallback` object for the current `System.Text.Encoding` object.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value in a set operation is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A value cannot be assigned in a set operation because the current `System.Text.Encoding` object is read-only.</exception>
  /// <returns>The decoder fallback object for the current `System.Text.Encoding` object.</returns>
  public DecoderFallback DecoderFallback { get; set; }

  /// <summary>Gets the default encoding for this .NET implementation.</summary>
  /// <returns>The default encoding for this .NET implementation.</returns>
  public static Encoding Default { get; }

  /// <summary>Gets or sets the `System.Text.EncoderFallback` object for the current `System.Text.Encoding` object.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value in a set operation is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A value cannot be assigned in a set operation because the current `System.Text.Encoding` object is read-only.</exception>
  /// <returns>The encoder fallback object for the current `System.Text.Encoding` object.</returns>
  public EncoderFallback EncoderFallback { get; set; }

  /// <summary>When overridden in a derived class, gets the human-readable description of the current encoding.</summary>
  /// <returns>The human-readable description of the current `System.Text.Encoding`.</returns>
  public string EncodingName { get; }

  /// <summary>When overridden in a derived class, gets a name for the current encoding that can be used with mail agent header tags.</summary>
  /// <returns>A name for the current `System.Text.Encoding` to use with mail agent header tags. -or- An empty string (""), if the current `System.Text.Encoding` cannot be used.</returns>
  public string HeaderName { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current encoding can be used by browser clients for displaying content.</summary>
  /// <returns>`true` if the current `System.Text.Encoding` can be used by browser clients for displaying content; otherwise, `false`.</returns>
  public bool IsBrowserDisplay { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current encoding can be used by browser clients for saving content.</summary>
  /// <returns>`true` if the current `System.Text.Encoding` can be used by browser clients for saving content; otherwise, `false`.</returns>
  public bool IsBrowserSave { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current encoding can be used by mail and news clients for displaying content.</summary>
  /// <returns>`true` if the current `System.Text.Encoding` can be used by mail and news clients for displaying content; otherwise, `false`.</returns>
  public bool IsMailNewsDisplay { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current encoding can be used by mail and news clients for saving content.</summary>
  /// <returns>`true` if the current `System.Text.Encoding` can be used by mail and news clients for saving content; otherwise, `false`.</returns>
  public bool IsMailNewsSave { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current encoding is read-only.</summary>
  /// <returns>`true` if the current `System.Text.Encoding` is read-only; otherwise, `false`. The default is `true`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current encoding uses single-byte code points.</summary>
  /// <returns>`true` if the current `System.Text.Encoding` uses single-byte code points; otherwise, `false`.</returns>
  public bool IsSingleByte { get; }

  /// <summary>Gets an encoding for the Latin1 character set (ISO-8859-1).</summary>
  public static Encoding Latin1 { get; }

  /// <summary>When overridden in a derived class, returns a span containing the sequence of bytes that specifies the encoding used.</summary>
  /// <returns>A byte span containing a sequence of bytes that specifies the encoding used, or a span of length zero, if a preamble is not required.</returns>
  public ReadOnlySpan<byte> Preamble { get; }

  /// <summary>Gets an encoding for the UTF-16 format using the little endian byte order.</summary>
  /// <returns>An encoding for the UTF-16 format using the little endian byte order.</returns>
  public static Encoding Unicode { get; }

  /// <summary>Gets an encoding for the UTF-32 format using the little endian byte order.</summary>
  /// <returns>An encoding object for the UTF-32 format using the little endian byte order.</returns>
  public static Encoding UTF32 { get; }

  /// <summary>Gets an encoding for the UTF-7 format.</summary>
  /// <returns>An encoding for the UTF-7 format.</returns>
  public static Encoding UTF7 { get; }

  /// <summary>Gets an encoding for the UTF-8 format.</summary>
  /// <returns>An encoding for the UTF-8 format.</returns>
  public static Encoding UTF8 { get; }

  /// <summary>When overridden in a derived class, gets the name registered with the Internet Assigned Numbers Authority (IANA) for the current encoding.</summary>
  /// <returns>The IANA name for the current `System.Text.Encoding`.</returns>
  public string WebName { get; }

  /// <summary>When overridden in a derived class, gets the Windows operating system code page that most closely corresponds to the current encoding.</summary>
  /// <returns>The Windows operating system code page that most closely corresponds to the current `System.Text.Encoding`.</returns>
  public int WindowsCodePage { get; }

  /// <summary>When overridden in a derived class, creates a shallow copy of the current `System.Text.Encoding` object.</summary>
  /// <returns>A copy of the current `System.Text.Encoding` object.</returns>
  public object Clone();

  /// <summary>Converts an entire byte array from one encoding to another.</summary>
  /// <param name="srcEncoding">The encoding format of `bytes`.</param>
  /// <param name="dstEncoding">The target encoding format.</param>
  /// <param name="bytes">The bytes to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`srcEncoding` is `null`. -or- `dstEncoding` is `null`. -or- `bytes` is `null`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- srcEncoding. `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- dstEncoding. `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>An array of type `System.Byte` containing the results of converting `bytes` from `srcEncoding` to `dstEncoding`.</returns>
  public static byte[] Convert(Encoding srcEncoding, Encoding dstEncoding, byte[] bytes);

  /// <summary>Converts a range of bytes in a byte array from one encoding to another.</summary>
  /// <param name="srcEncoding">The encoding of the source array, `bytes`.</param>
  /// <param name="dstEncoding">The encoding of the output array.</param>
  /// <param name="bytes">The array of bytes to convert.</param>
  /// <param name="index">The index of the first element of `bytes` to convert.</param>
  /// <param name="count">The number of bytes to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`srcEncoding` is `null`. -or- `dstEncoding` is `null`. -or- `bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` and `count` do not specify a valid range in the byte array.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- srcEncoding. `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- dstEncoding. `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>An array of type `System.Byte` containing the result of converting a range of bytes in `bytes` from `srcEncoding` to `dstEncoding`.</returns>
  public static byte[] Convert(Encoding srcEncoding, Encoding dstEncoding, byte[] bytes, int index, int count);

  /// <summary>Creates a `System.IO.Stream` that serves to transcode data between an inner `System.Text.Encoding` and an outer `System.Text.Encoding`, similar to `System.Text.Encoding.Convert(System.Text.Encoding,System.Text.Encoding,System.Byte[])`.</summary>
  /// <param name="innerStream">The stream to wrap.</param>
  /// <param name="innerStreamEncoding">The encoding associated with `innerStream`.</param>
  /// <param name="outerStreamEncoding">The encoding associated with the `System.IO.Stream` that's returned by this method.</param>
  /// <param name="leaveOpen">`true` if disposing the `System.IO.Stream` returned by this method should `not` dispose `innerStream`.</param>
  /// <returns>A stream that transcodes the contents of `innerStream` as `outerStreamEncoding`.</returns>
  public static Stream CreateTranscodingStream(Stream innerStream, Encoding innerStreamEncoding, Encoding outerStreamEncoding, bool leaveOpen = false);

  /// <summary>Determines whether the specified `System.Object` is equal to the current instance.</summary>
  /// <param name="value">The `System.Object` to compare with the current instance.</param>
  /// <returns>`true` if `value` is an instance of `System.Text.Encoding` and is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding a set of characters starting at the specified character pointer.</summary>
  /// <param name="chars">A pointer to the first character to encode.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding the specified characters.</returns>
  public int GetByteCount(char* chars, int count);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding all the characters in the specified character array.</summary>
  /// <param name="chars">The character array containing the characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding all the characters in the specified character array.</returns>
  public int GetByteCount(char[] chars);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding a set of characters from the specified character array.</summary>
  /// <param name="chars">The character array containing the set of characters to encode.</param>
  /// <param name="index">The index of the first character to encode.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `chars`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding the specified characters.</returns>
  public int GetByteCount(char[] chars, int index, int count);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding the characters in the specified character span.</summary>
  /// <param name="chars">The span of characters to encode.</param>
  /// <returns>The number of bytes produced by encoding the specified character span.</returns>
  public int GetByteCount(ReadOnlySpan<char> chars);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding the characters in the specified string.</summary>
  /// <param name="s">The string containing the set of characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding the specified characters.</returns>
  public int GetByteCount(string s);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding a set of characters from the specified string.</summary>
  /// <param name="s">The string containing the set of characters to encode.</param>
  /// <param name="index">The index of the first character to encode.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <returns>The number of bytes produced by encoding the string.</returns>
  public int GetByteCount(string s, int index, int count);

  /// <summary>When overridden in a derived class, encodes a set of characters starting at the specified character pointer into a sequence of bytes that are stored starting at the specified byte pointer.</summary>
  /// <param name="chars">A pointer to the first character to encode.</param>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <param name="bytes">A pointer to the location at which to start writing the resulting sequence of bytes.</param>
  /// <param name="byteCount">The maximum number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`. -or- `bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charCount` or `byteCount` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`byteCount` is less than the resulting number of bytes.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The actual number of bytes written at the location indicated by the `bytes` parameter.</returns>
  public int GetBytes(char* chars, int charCount, byte* bytes, int byteCount);

  /// <summary>When overridden in a derived class, encodes all the characters in the specified character array into a sequence of bytes.</summary>
  /// <param name="chars">The character array containing the characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>A byte array containing the results of encoding the specified set of characters.</returns>
  public byte[] GetBytes(char[] chars);

  /// <summary>When overridden in a derived class, encodes a set of characters from the specified character array into a sequence of bytes.</summary>
  /// <param name="chars">The character array containing the set of characters to encode.</param>
  /// <param name="index">The index of the first character to encode.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `chars`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>A byte array containing the results of encoding the specified set of characters.</returns>
  public byte[] GetBytes(char[] chars, int index, int count);

  /// <summary>When overridden in a derived class, encodes a set of characters from the specified character array into the specified byte array.</summary>
  /// <param name="chars">The character array containing the set of characters to encode.</param>
  /// <param name="charIndex">The index of the first character to encode.</param>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <param name="bytes">The byte array to contain the resulting sequence of bytes.</param>
  /// <param name="byteIndex">The index at which to start writing the resulting sequence of bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`. -or- `bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charIndex` or `charCount` or `byteIndex` is less than zero. -or- `charIndex` and `charCount` do not denote a valid range in `chars`. -or- `byteIndex` is not a valid index in `bytes`.</exception>
  /// <exception cref="T:System.ArgumentException">`bytes` does not have enough capacity from `byteIndex` to the end of the array to accommodate the resulting bytes.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The actual number of bytes written into `bytes`.</returns>
  public int GetBytes(char[] chars, int charIndex, int charCount, byte[] bytes, int byteIndex);

  /// <summary>When overridden in a derived class, encodes into a span of bytes a set of characters from the specified read-only span.</summary>
  /// <param name="chars">The span containing the set of characters to encode.</param>
  /// <param name="bytes">The byte span to hold the encoded bytes.</param>
  /// <returns>The number of encoded bytes.</returns>
  public int GetBytes(ReadOnlySpan<char> chars, Span<byte> bytes);

  /// <summary>When overridden in a derived class, encodes all the characters in the specified string into a sequence of bytes.</summary>
  /// <param name="s">The string containing the characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>A byte array containing the results of encoding the specified set of characters.</returns>
  public byte[] GetBytes(string s);

  /// <summary>When overridden in a derived class, encodes into an array of bytes the number of characters specified by `count` in the specified string, starting from the specified `index`.</summary>
  /// <param name="s">The string containing the characters to encode.</param>
  /// <param name="index">The index inside the string to start the encoding from.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <returns>A byte array containing the results of encoding the specified set of characters.</returns>
  public byte[] GetBytes(string s, int index, int count);

  /// <summary>When overridden in a derived class, encodes a set of characters from the specified string into the specified byte array.</summary>
  /// <param name="s">The string containing the set of characters to encode.</param>
  /// <param name="charIndex">The index of the first character to encode.</param>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <param name="bytes">The byte array to contain the resulting sequence of bytes.</param>
  /// <param name="byteIndex">The index at which to start writing the resulting sequence of bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`. -or- `bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charIndex` or `charCount` or `byteIndex` is less than zero. -or- `charIndex` and `charCount` do not denote a valid range in `s`. -or- `byteIndex` is not a valid index in `bytes`.</exception>
  /// <exception cref="T:System.ArgumentException">`bytes` does not have enough capacity from `byteIndex` to the end of the array to accommodate the resulting bytes.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The actual number of bytes written into `bytes`.</returns>
  public int GetBytes(string s, int charIndex, int charCount, byte[] bytes, int byteIndex);

  /// <summary>When overridden in a derived class, calculates the number of characters produced by decoding a sequence of bytes starting at the specified byte pointer.</summary>
  /// <param name="bytes">A pointer to the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes.</returns>
  public int GetCharCount(byte* bytes, int count);

  /// <summary>When overridden in a derived class, calculates the number of characters produced by decoding all the bytes in the specified byte array.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes.</returns>
  public int GetCharCount(byte[] bytes);

  /// <summary>When overridden in a derived class, calculates the number of characters produced by decoding a sequence of bytes from the specified byte array.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="index">The index of the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `bytes`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes.</returns>
  public int GetCharCount(byte[] bytes, int index, int count);

  /// <summary>When overridden in a derived class, calculates the number of characters produced by decoding the provided read-only byte span.</summary>
  /// <param name="bytes">A read-only byte span to decode.</param>
  /// <returns>The number of characters produced by decoding the byte span.</returns>
  public int GetCharCount(ReadOnlySpan<byte> bytes);

  /// <summary>When overridden in a derived class, decodes a sequence of bytes starting at the specified byte pointer into a set of characters that are stored starting at the specified character pointer.</summary>
  /// <param name="bytes">A pointer to the first byte to decode.</param>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <param name="chars">A pointer to the location at which to start writing the resulting set of characters.</param>
  /// <param name="charCount">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`. -or- `chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` or `charCount` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`charCount` is less than the resulting number of characters.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The actual number of characters written at the location indicated by the `chars` parameter.</returns>
  public int GetChars(byte* bytes, int byteCount, char* chars, int charCount);

  /// <summary>When overridden in a derived class, decodes all the bytes in the specified byte array into a set of characters.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>A character array containing the results of decoding the specified sequence of bytes.</returns>
  public char[] GetChars(byte[] bytes);

  /// <summary>When overridden in a derived class, decodes a sequence of bytes from the specified byte array into a set of characters.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="index">The index of the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `bytes`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>A character array containing the results of decoding the specified sequence of bytes.</returns>
  public char[] GetChars(byte[] bytes, int index, int count);

  /// <summary>When overridden in a derived class, decodes a sequence of bytes from the specified byte array into the specified character array.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="byteIndex">The index of the first byte to decode.</param>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <param name="chars">The character array to contain the resulting set of characters.</param>
  /// <param name="charIndex">The index at which to start writing the resulting set of characters.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`. -or- `chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteIndex` or `byteCount` or `charIndex` is less than zero. -or- `byteIndex` and `byteCount` do not denote a valid range in `bytes`. -or- `charIndex` is not a valid index in `chars`.</exception>
  /// <exception cref="T:System.ArgumentException">`chars` does not have enough capacity from `charIndex` to the end of the array to accommodate the resulting characters.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The actual number of characters written into `chars`.</returns>
  public int GetChars(byte[] bytes, int byteIndex, int byteCount, char[] chars, int charIndex);

  /// <summary>When overridden in a derived class, decodes all the bytes in the specified read-only byte span into a character span.</summary>
  /// <param name="bytes">A read-only span containing the sequence of bytes to decode.</param>
  /// <param name="chars">The character span receiving the decoded bytes.</param>
  /// <returns>The actual number of characters written at the span indicated by the `chars` parameter.</returns>
  public int GetChars(ReadOnlySpan<byte> bytes, Span<char> chars);

  /// <summary>When overridden in a derived class, obtains a decoder that converts an encoded sequence of bytes into a sequence of characters.</summary>
  /// <returns>A `System.Text.Decoder` that converts an encoded sequence of bytes into a sequence of characters.</returns>
  public Decoder GetDecoder();

  /// <summary>When overridden in a derived class, obtains an encoder that converts a sequence of Unicode characters into an encoded sequence of bytes.</summary>
  /// <returns>A `System.Text.Encoder` that converts a sequence of Unicode characters into an encoded sequence of bytes.</returns>
  public Encoder GetEncoder();

  /// <summary>Returns the encoding associated with the specified code page identifier.</summary>
  /// <param name="codepage">The code page identifier of the preferred encoding. For a list of possible values, see `System.Text.Encoding`. -or- 0 (zero), to use the default encoding.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`codepage` is less than zero or greater than 65535.</exception>
  /// <exception cref="T:System.ArgumentException">`codepage` is not supported by the underlying platform.</exception>
  /// <exception cref="T:System.NotSupportedException">`codepage` is not supported by the underlying platform.</exception>
  /// <returns>The encoding that is associated with the specified code page.</returns>
  public static Encoding GetEncoding(int codepage);

  /// <summary>Returns the encoding associated with the specified code page identifier. Parameters specify an error handler for characters that cannot be encoded and byte sequences that cannot be decoded.</summary>
  /// <param name="codepage">The code page identifier of the preferred encoding. For a list of possible values, see `System.Text.Encoding`. -or- 0 (zero), to use the default encoding.</param>
  /// <param name="encoderFallback">An object that provides an error-handling procedure when a character cannot be encoded with the current encoding.</param>
  /// <param name="decoderFallback">An object that provides an error-handling procedure when a byte sequence cannot be decoded with the current encoding.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`codepage` is less than zero or greater than 65535.</exception>
  /// <exception cref="T:System.ArgumentException">`codepage` is not supported by the underlying platform.</exception>
  /// <exception cref="T:System.NotSupportedException">`codepage` is not supported by the underlying platform.</exception>
  /// <returns>The encoding that is associated with the specified code page.</returns>
  public static Encoding GetEncoding(int codepage, EncoderFallback encoderFallback, DecoderFallback decoderFallback);

  /// <summary>Returns the encoding associated with the specified code page name.</summary>
  /// <param name="name">The code page name of the preferred encoding. Any value returned by the `System.Text.Encoding.WebName` property is valid. For a list of possible values, see `System.Text.Encoding`.</param>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid code page name. -or- The code page indicated by `name` is not supported by the underlying platform.</exception>
  /// <returns>The encoding associated with the specified code page.</returns>
  public static Encoding GetEncoding(string name);

  /// <summary>Returns the encoding associated with the specified code page name. Parameters specify an error handler for characters that cannot be encoded and byte sequences that cannot be decoded.</summary>
  /// <param name="name">The code page name of the preferred encoding. Any value returned by the `System.Text.Encoding.WebName` property is valid. Possible values are listed in the Name column of the table that appears in the `System.Text.Encoding` class topic.</param>
  /// <param name="encoderFallback">An object that provides an error-handling procedure when a character cannot be encoded with the current encoding.</param>
  /// <param name="decoderFallback">An object that provides an error-handling procedure when a byte sequence cannot be decoded with the current encoding.</param>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid code page name. -or- The code page indicated by `name` is not supported by the underlying platform.</exception>
  /// <returns>The encoding that is associated with the specified code page.</returns>
  public static Encoding GetEncoding(string name, EncoderFallback encoderFallback, DecoderFallback decoderFallback);

  /// <summary>Returns an array that contains all encodings.</summary>
  /// <returns>An array that contains all encodings.</returns>
  public static EncodingInfo[] GetEncodings();

  /// <summary>Returns the hash code for the current instance.</summary>
  /// <returns>The hash code for the current instance.</returns>
  public int GetHashCode();

  /// <summary>When overridden in a derived class, calculates the maximum number of bytes produced by encoding the specified number of characters.</summary>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charCount` is less than zero.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The maximum number of bytes produced by encoding the specified number of characters.</returns>
  public int GetMaxByteCount(int charCount);

  /// <summary>When overridden in a derived class, calculates the maximum number of characters produced by decoding the specified number of bytes.</summary>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is less than zero.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The maximum number of characters produced by decoding the specified number of bytes.</returns>
  public int GetMaxCharCount(int byteCount);

  /// <summary>When overridden in a derived class, returns a sequence of bytes that specifies the encoding used.</summary>
  /// <returns>A byte array containing a sequence of bytes that specifies the encoding used. -or- A byte array of length zero, if a preamble is not required.</returns>
  public byte[] GetPreamble();

  /// <summary>When overridden in a derived class, decodes a specified number of bytes starting at a specified address into a string.</summary>
  /// <param name="bytes">A pointer to a byte array.</param>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is a null pointer.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is less than zero.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (see Character Encoding in .NET for a complete explanation) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>A string that contains the results of decoding the specified sequence of bytes.</returns>
  public string GetString(byte* bytes, int byteCount);

  /// <summary>When overridden in a derived class, decodes all the bytes in the specified byte array into a string.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentException">The byte array contains invalid Unicode code points.</exception>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>A string that contains the results of decoding the specified sequence of bytes.</returns>
  public string GetString(byte[] bytes);

  /// <summary>When overridden in a derived class, decodes a sequence of bytes from the specified byte array into a string.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="index">The index of the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentException">The byte array contains invalid Unicode code points.</exception>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `bytes`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>A string that contains the results of decoding the specified sequence of bytes.</returns>
  public string GetString(byte[] bytes, int index, int count);

  /// <summary>When overridden in a derived class, decodes all the bytes in the specified byte span into a string.</summary>
  /// <param name="bytes">A read-only byte span to decode to a Unicode string.</param>
  /// <returns>A string that contains the decoded bytes from the provided read-only span.</returns>
  public string GetString(ReadOnlySpan<byte> bytes);

  /// <summary>Gets a value indicating whether the current encoding is always normalized, using the default normalization form.</summary>
  /// <returns>`true` if the current `System.Text.Encoding` is always normalized; otherwise, `false`. The default is `false`.</returns>
  public bool IsAlwaysNormalized();

  /// <summary>When overridden in a derived class, gets a value indicating whether the current encoding is always normalized, using the specified normalization form.</summary>
  /// <param name="form">One of the `System.Text.NormalizationForm` values.</param>
  /// <returns>`true` if the current `System.Text.Encoding` object is always normalized using the specified `System.Text.NormalizationForm` value; otherwise, `false`. The default is `false`.</returns>
  public bool IsAlwaysNormalized(NormalizationForm form);

  /// <summary>Registers an encoding provider.</summary>
  /// <param name="provider">A subclass of `System.Text.EncodingProvider` that provides access to additional character encodings.</param>
  /// <exception cref="T:System.ArgumentNullException">`provider` is `null`.</exception>
  public static void RegisterProvider(EncodingProvider provider);

  /// <summary>Encodes into a span of bytes a set of characters from the specified read-only span if the destination is large enough.</summary>
  /// <param name="chars">The span containing the set of characters to encode.</param>
  /// <param name="bytes">The byte span to hold the encoded bytes.</param>
  /// <param name="bytesWritten">Upon successful completion of the operation, the number of bytes encoded into `bytes`.</param>
  /// <returns>`true` if all of the characters were encoded into the destination; `false` if the destination was too small to contain all the encoded bytes.</returns>
  public bool TryGetBytes(ReadOnlySpan<char> chars, Span<byte> bytes, out int bytesWritten);

  /// <summary>Decodes into a span of chars a set of bytes from the specified read-only span if the destination is large enough.</summary>
  /// <param name="bytes">A read-only span containing the sequence of bytes to decode.</param>
  /// <param name="chars">The character span receiving the decoded bytes.</param>
  /// <param name="charsWritten">Upon successful completion of the operation, the number of chars decoded into `chars`.</param>
  /// <returns>`true` if all of the characters were decoded into the destination; `false` if the destination was too small to contain all the decoded chars.</returns>
  public bool TryGetChars(ReadOnlySpan<byte> bytes, Span<char> chars, out int charsWritten);
}
