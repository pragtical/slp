using System.Text;

/// <summary>Converts a set of characters into a sequence of bytes.</summary>
public class Encoder {

  /// <summary>Gets or sets a `System.Text.EncoderFallback` object for the current `System.Text.Encoder` object.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value in a set operation is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentException">A new value cannot be assigned in a set operation because the current `System.Text.EncoderFallbackBuffer` object contains data that has not been encoded yet.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoder.Fallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>A `System.Text.EncoderFallback` object.</returns>
  public EncoderFallback Fallback { get; set; }

  /// <summary>Gets the `System.Text.EncoderFallbackBuffer` object associated with the current `System.Text.Encoder` object.</summary>
  /// <returns>A `System.Text.EncoderFallbackBuffer` object.</returns>
  public EncoderFallbackBuffer FallbackBuffer { get; }

  /// <summary>Converts a buffer of Unicode characters to an encoded byte sequence and stores the result in another buffer.</summary>
  /// <param name="chars">The address of a string of UTF-16 encoded characters to convert.</param>
  /// <param name="charCount">The number of characters in `chars` to convert.</param>
  /// <param name="bytes">The address of a buffer to store the converted bytes.</param>
  /// <param name="byteCount">The maximum number of bytes in `bytes` to use in the conversion.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise, `false`.</param>
  /// <param name="charsUsed">When this method returns, contains the number of characters from `chars` that were used in the conversion. This parameter is passed uninitialized.</param>
  /// <param name="bytesUsed">When this method returns, contains the number of bytes that were used in the conversion. This parameter is passed uninitialized.</param>
  /// <param name="completed">When this method returns, contains `true` if all the characters specified by `charCount` were converted; otherwise, `false`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` or `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charCount` or `byteCount` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The output buffer is too small to contain any of the converted input. The output buffer should be greater than or equal to the size indicated by the `erload:System.Text.Encoder.GetByteCount` method.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoder.Fallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  public void Convert(char* chars, int charCount, byte* bytes, int byteCount, bool flush, out int charsUsed, out int bytesUsed, out bool completed);

  /// <summary>Converts an array of Unicode characters to an encoded byte sequence and stores the result in an array of bytes.</summary>
  /// <param name="chars">An array of characters to convert.</param>
  /// <param name="charIndex">The first element of `chars` to convert.</param>
  /// <param name="charCount">The number of elements of `chars` to convert.</param>
  /// <param name="bytes">An array where the converted bytes are stored.</param>
  /// <param name="byteIndex">The first element of `bytes` in which data is stored.</param>
  /// <param name="byteCount">The maximum number of elements of `bytes` to use in the conversion.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise, `false`.</param>
  /// <param name="charsUsed">When this method returns, contains the number of characters from `chars` that were used in the conversion. This parameter is passed uninitialized.</param>
  /// <param name="bytesUsed">When this method returns, contains the number of bytes that were produced by the conversion. This parameter is passed uninitialized.</param>
  /// <param name="completed">When this method returns, contains `true` if all the characters specified by `charCount` were converted; otherwise, `false`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` or `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charIndex`, `charCount`, `byteIndex`, or `byteCount` is less than zero. -or- The length of `chars` - `charIndex` is less than `charCount`. -or- The length of `bytes` - `byteIndex` is less than `byteCount`.</exception>
  /// <exception cref="T:System.ArgumentException">The output buffer is too small to contain any of the converted input. The output buffer should be greater than or equal to the size indicated by the `erload:System.Text.Encoder.GetByteCount` method.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoder.Fallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  public void Convert(char[] chars, int charIndex, int charCount, byte[] bytes, int byteIndex, int byteCount, bool flush, out int charsUsed, out int bytesUsed, out bool completed);

  /// <summary>Converts a span of Unicode characters to an encoded byte sequence and stores the result in another buffer.</summary>
  /// <param name="chars">The span of UTF-16 encoded characters to convert.</param>
  /// <param name="bytes">The span buffer to store the converted bytes.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise, `false`.</param>
  /// <param name="charsUsed">When this method returns, contains the number of characters from `chars` that were used in the conversion. This parameter is passed uninitialized.</param>
  /// <param name="bytesUsed">When this method returns, contains the number of bytes that were used in the conversion. This parameter is passed uninitialized.</param>
  /// <param name="completed">When this method returns, contains `true` if all the characters in `chars` were converted; otherwise, `false`. This parameter is passed uninitialized.</param>
  public void Convert(ReadOnlySpan<char> chars, Span<byte> bytes, bool flush, out int charsUsed, out int bytesUsed, out bool completed);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding a set of characters starting at the specified character pointer. A parameter indicates whether to clear the internal state of the encoder after the calculation.</summary>
  /// <param name="chars">A pointer to the first character to encode.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <param name="flush">`true` to simulate clearing the internal state of the encoder after the calculation; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null` (`Nothing` in Visual Basic .NET).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoder.Fallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding the specified characters and any characters in the internal buffer.</returns>
  public int GetByteCount(char* chars, int count, bool flush);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding a set of characters from the specified character array. A parameter indicates whether to clear the internal state of the encoder after the calculation.</summary>
  /// <param name="chars">The character array containing the set of characters to encode.</param>
  /// <param name="index">The index of the first character to encode.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <param name="flush">`true` to simulate clearing the internal state of the encoder after the calculation; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `chars`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoder.Fallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding the specified characters and any characters in the internal buffer.</returns>
  public int GetByteCount(char[] chars, int index, int count, bool flush);

  /// <summary>When overridden in a derived class, calculates the number of bytes produced by encoding a set of characters in the 'chars' span. A parameter indicates whether to clear the internal state of the encoder after the calculation.</summary>
  /// <param name="chars">A character span to encode.</param>
  /// <param name="flush">`true` to simulate clearing the internal state of the encoder after the calculation; otherwise, `false`.</param>
  /// <returns>The number of bytes produced by encoding the specified characters and any characters in the internal buffer.</returns>
  public int GetByteCount(ReadOnlySpan<char> chars, bool flush);

  /// <summary>When overridden in a derived class, encodes a set of characters starting at the specified character pointer and any characters in the internal buffer into a sequence of bytes that are stored starting at the specified byte pointer. A parameter indicates whether to clear the internal state of the encoder after the conversion.</summary>
  /// <param name="chars">A pointer to the first character to encode.</param>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <param name="bytes">A pointer to the location at which to start writing the resulting sequence of bytes.</param>
  /// <param name="byteCount">The maximum number of bytes to write.</param>
  /// <param name="flush">`true` to clear the internal state of the encoder after the conversion; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null` (`Nothing`). -or- `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charCount` or `byteCount` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`byteCount` is less than the resulting number of bytes.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoder.Fallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The actual number of bytes written at the location indicated by the `bytes` parameter.</returns>
  public int GetBytes(char* chars, int charCount, byte* bytes, int byteCount, bool flush);

  /// <summary>When overridden in a derived class, encodes a set of characters from the specified character array and any characters in the internal buffer into the specified byte array. A parameter indicates whether to clear the internal state of the encoder after the conversion.</summary>
  /// <param name="chars">The character array containing the set of characters to encode.</param>
  /// <param name="charIndex">The index of the first character to encode.</param>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <param name="bytes">The byte array to contain the resulting sequence of bytes.</param>
  /// <param name="byteIndex">The index at which to start writing the resulting sequence of bytes.</param>
  /// <param name="flush">`true` to clear the internal state of the encoder after the conversion; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null` (`Nothing`). -or- `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charIndex` or `charCount` or `byteIndex` is less than zero. -or- `charIndex` and `charCount` do not denote a valid range in `chars`. -or- `byteIndex` is not a valid index in `bytes`.</exception>
  /// <exception cref="T:System.ArgumentException">`bytes` does not have enough capacity from `byteIndex` to the end of the array to accommodate the resulting bytes.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoder.Fallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The actual number of bytes written into `bytes`.</returns>
  public int GetBytes(char[] chars, int charIndex, int charCount, byte[] bytes, int byteIndex, bool flush);

  /// <summary>When overridden in a derived class, encodes a set of characters in the input characters span and any characters in the internal buffer into a sequence of bytes that are stored in the input byte span. A parameter indicates whether to clear the internal state of the encoder after the conversion.</summary>
  /// <param name="chars">A character span to encode.</param>
  /// <param name="bytes">A byte span to write the resulting sequence of bytes to.</param>
  /// <param name="flush">`true` to clear the internal state of the encoder after the conversion; otherwise, `false`.</param>
  /// <returns>The actual number of bytes written at the location indicated by the `bytes` parameter.</returns>
  public int GetBytes(ReadOnlySpan<char> chars, Span<byte> bytes, bool flush);

  /// <summary>When overridden in a derived class, sets the encoder back to its initial state.</summary>
  public void Reset();
}
