using System.Text;

/// <summary>Converts a sequence of encoded bytes into a set of characters.</summary>
public class Decoder {

  /// <summary>Gets or sets a `System.Text.DecoderFallback` object for the current `System.Text.Decoder` object.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value in a set operation is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentException">A new value cannot be assigned in a set operation because the current `System.Text.DecoderFallbackBuffer` object contains data that has not been decoded yet.</exception>
  /// <returns>A `System.Text.DecoderFallback` object.</returns>
  public DecoderFallback Fallback { get; set; }

  /// <summary>Gets the `System.Text.DecoderFallbackBuffer` object associated with the current `System.Text.Decoder` object.</summary>
  /// <returns>A `System.Text.DecoderFallbackBuffer` object.</returns>
  public DecoderFallbackBuffer FallbackBuffer { get; }

  /// <summary>Converts a buffer of encoded bytes to UTF-16 encoded characters and stores the result in another buffer.</summary>
  /// <param name="bytes">The address of a buffer that contains the byte sequences to convert.</param>
  /// <param name="byteCount">The number of bytes in `bytes` to convert.</param>
  /// <param name="chars">The address of a buffer to store the converted characters.</param>
  /// <param name="charCount">The maximum number of characters in `chars` to use in the conversion.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise, `false`.</param>
  /// <param name="bytesUsed">When this method returns, contains the number of bytes that were produced by the conversion. This parameter is passed uninitialized.</param>
  /// <param name="charsUsed">When this method returns, contains the number of characters from `chars` that were used in the conversion. This parameter is passed uninitialized.</param>
  /// <param name="completed">When this method returns, contains `true` if all the characters specified by `byteCount` were converted; otherwise, `false`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` or `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charCount` or `byteCount` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The output buffer is too small to contain any of the converted input. The output buffer should be at least 2 chars in size to accomodate at least one surrogate character pair.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Decoder.Fallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  public void Convert(byte* bytes, int byteCount, char* chars, int charCount, bool flush, out int bytesUsed, out int charsUsed, out bool completed);

  /// <summary>Converts an array of encoded bytes to UTF-16 encoded characters and stores the result in a character array.</summary>
  /// <param name="bytes">A byte array to convert.</param>
  /// <param name="byteIndex">The first element of `bytes` to convert.</param>
  /// <param name="byteCount">The number of elements of `bytes` to convert.</param>
  /// <param name="chars">An array to store the converted characters.</param>
  /// <param name="charIndex">The first element of `chars` in which data is stored.</param>
  /// <param name="charCount">The maximum number of elements of `chars` to use in the conversion.</param>
  /// <param name="flush">`true` to indicate that no further data is to be converted; otherwise, `false`.</param>
  /// <param name="bytesUsed">When this method returns, contains the number of bytes that were used in the conversion. This parameter is passed uninitialized.</param>
  /// <param name="charsUsed">When this method returns, contains the number of characters from `chars` that were produced by the conversion. This parameter is passed uninitialized.</param>
  /// <param name="completed">When this method returns, contains `true` if all the characters specified by `byteCount` were converted; otherwise, `false`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` or `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charIndex`, `charCount`, `byteIndex`, or `byteCount` is less than zero. -or- The length of `chars` - `charIndex` is less than `charCount`. -or- The length of `bytes` - `byteIndex` is less than `byteCount`.</exception>
  /// <exception cref="T:System.ArgumentException">The output buffer is too small to contain any of the converted input. The output buffer should be at least 2 chars in size to accomodate at least one surrogate character pair.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Decoder.Fallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  public void Convert(byte[] bytes, int byteIndex, int byteCount, char[] chars, int charIndex, int charCount, bool flush, out int bytesUsed, out int charsUsed, out bool completed);

  /// <summary>Converts a span of encoded bytes to UTF-16 encoded characters and stores the result in another span buffer.</summary>
  /// <param name="bytes">A read-only bytes span containing the sequence to convert.</param>
  /// <param name="chars">The span to store the converted characters.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise, `false`.</param>
  /// <param name="bytesUsed">When this method returns, contains the number of bytes that were produced by the conversion. This parameter is passed uninitialized.</param>
  /// <param name="charsUsed">When this method returns, contains the number of characters from `chars` that were used in the conversion. This parameter is passed uninitialized.</param>
  /// <param name="completed">When this method returns, contains `true` if all the specified characters were converted; otherwise, `false`. This parameter is passed uninitialized.</param>
  public void Convert(ReadOnlySpan<byte> bytes, Span<char> chars, bool flush, out int bytesUsed, out int charsUsed, out bool completed);

  /// <summary>When overridden in a derived class, calculates the number of characters produced by decoding a sequence of bytes starting at the specified byte pointer. A parameter indicates whether to clear the internal state of the decoder after the calculation.</summary>
  /// <param name="bytes">A pointer to the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <param name="flush">`true` to simulate clearing the internal state of the encoder after the calculation; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing` in Visual Basic .NET).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Decoder.Fallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes and any bytes in the internal buffer.</returns>
  public int GetCharCount(byte* bytes, int count, bool flush);

  /// <summary>When overridden in a derived class, calculates the number of characters produced by decoding a sequence of bytes from the specified byte array.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="index">The index of the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `bytes`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Decoder.Fallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes and any bytes in the internal buffer.</returns>
  public int GetCharCount(byte[] bytes, int index, int count);

  /// <summary>When overridden in a derived class, calculates the number of characters produced by decoding a sequence of bytes from the specified byte array. A parameter indicates whether to clear the internal state of the decoder after the calculation.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="index">The index of the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <param name="flush">`true` to simulate clearing the internal state of the encoder after the calculation; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `bytes`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Decoder.Fallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes and any bytes in the internal buffer.</returns>
  public int GetCharCount(byte[] bytes, int index, int count, bool flush);

  /// <summary>When overridden in a derived class, calculates the number of characters produced by decoding the sequence of bytes in the span. A parameter indicates whether to clear the internal state of the decoder after the calculation.</summary>
  /// <param name="bytes">A byte span to decode.</param>
  /// <param name="flush">`true` to simulate clearing the internal state of the encoder after the calculation; otherwise, `false`.</param>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes and any bytes in the internal buffer.</returns>
  public int GetCharCount(ReadOnlySpan<byte> bytes, bool flush);

  /// <summary>When overridden in a derived class, decodes a sequence of bytes starting at the specified byte pointer and any bytes in the internal buffer into a set of characters that are stored starting at the specified character pointer. A parameter indicates whether to clear the internal state of the decoder after the conversion.</summary>
  /// <param name="bytes">A pointer to the first byte to decode.</param>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <param name="chars">A pointer to the location at which to start writing the resulting set of characters.</param>
  /// <param name="charCount">The maximum number of characters to write.</param>
  /// <param name="flush">`true` to clear the internal state of the decoder after the conversion; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`). -or- `chars` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` or `charCount` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`charCount` is less than the resulting number of characters.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Decoder.Fallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The actual number of characters written at the location indicated by the `chars` parameter.</returns>
  public int GetChars(byte* bytes, int byteCount, char* chars, int charCount, bool flush);

  /// <summary>When overridden in a derived class, decodes a sequence of bytes from the specified byte array and any bytes in the internal buffer into the specified character array.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="byteIndex">The index of the first byte to decode.</param>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <param name="chars">The character array to contain the resulting set of characters.</param>
  /// <param name="charIndex">The index at which to start writing the resulting set of characters.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`). -or- `chars` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteIndex` or `byteCount` or `charIndex` is less than zero. -or- `byteIndex` and `byteCount` do not denote a valid range in `bytes`. -or- `charIndex` is not a valid index in `chars`.</exception>
  /// <exception cref="T:System.ArgumentException">`chars` does not have enough capacity from `charIndex` to the end of the array to accommodate the resulting characters.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Decoder.Fallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The actual number of characters written into `chars`.</returns>
  public int GetChars(byte[] bytes, int byteIndex, int byteCount, char[] chars, int charIndex);

  /// <summary>When overridden in a derived class, decodes a sequence of bytes from the specified byte array and any bytes in the internal buffer into the specified character array. A parameter indicates whether to clear the internal state of the decoder after the conversion.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="byteIndex">The index of the first byte to decode.</param>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <param name="chars">The character array to contain the resulting set of characters.</param>
  /// <param name="charIndex">The index at which to start writing the resulting set of characters.</param>
  /// <param name="flush">`true` to clear the internal state of the decoder after the conversion; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`). -or- `chars` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteIndex` or `byteCount` or `charIndex` is less than zero. -or- `byteIndex` and `byteCount` do not denote a valid range in `bytes`. -or- `charIndex` is not a valid index in `chars`.</exception>
  /// <exception cref="T:System.ArgumentException">`chars` does not have enough capacity from `charIndex` to the end of the array to accommodate the resulting characters.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Decoder.Fallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The actual number of characters written into the `chars` parameter.</returns>
  public int GetChars(byte[] bytes, int byteIndex, int byteCount, char[] chars, int charIndex, bool flush);

  /// <summary>When overridden in a derived class, decodes a sequence of span bytes and any bytes in the internal buffer into a set of characters that are stored starting at the specified character pointer. A parameter indicates whether to clear the internal state of the decoder after the conversion.</summary>
  /// <param name="bytes">A byte span to decode.</param>
  /// <param name="chars">A span to write the resulting set of characters.</param>
  /// <param name="flush">`true` to clear the internal state of the decoder after the conversion; otherwise, `false`.</param>
  /// <returns>The actual number of characters written at the span indicated by the `chars` parameter.</returns>
  public int GetChars(ReadOnlySpan<byte> bytes, Span<char> chars, bool flush);

  /// <summary>When overridden in a derived class, sets the decoder back to its initial state.</summary>
  public void Reset();
}
