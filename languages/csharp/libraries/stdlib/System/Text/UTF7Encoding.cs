using System.Text;

/// <summary>Represents a UTF-7 encoding of Unicode characters.</summary>
public class UTF7Encoding : Encoding {

  /// <summary>Initializes a new instance of the `System.Text.UTF7Encoding` class.</summary>
  public UTF7Encoding();

  /// <summary>Initializes a new instance of the `System.Text.UTF7Encoding` class. A parameter specifies whether to allow optional characters.</summary>
  /// <param name="allowOptionals">`true` to specify that optional characters are allowed; otherwise, `false`.</param>
  public UTF7Encoding(bool allowOptionals);

  /// <summary>Gets a value indicating whether the specified object is equal to the current `System.Text.UTF7Encoding` object.</summary>
  /// <param name="value">An object to compare to the current `System.Text.UTF7Encoding` object.</param>
  /// <returns>`true` if `value` is a `System.Text.UTF7Encoding` object and is equal to the current `System.Text.UTF7Encoding` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Calculates the number of bytes produced by encoding a set of characters starting at the specified character pointer.</summary>
  /// <param name="chars">A pointer to the first character to encode.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null` (`Nothing` in Visual Basic .NET).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero. -or- The resulting number of bytes is greater than the maximum number that can be returned as an int.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding the specified characters.</returns>
  public int GetByteCount(char* chars, int count);

  /// <summary>Calculates the number of bytes produced by encoding a set of characters from the specified character array.</summary>
  /// <param name="chars">The character array containing the set of characters to encode.</param>
  /// <param name="index">The index of the first character to encode.</param>
  /// <param name="count">The number of characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `chars`. -or- The resulting number of bytes is greater than the maximum number that can be returned as an int.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding the specified characters.</returns>
  public int GetByteCount(char[] chars, int index, int count);

  /// <summary>Calculates the number of bytes produced by encoding the characters in the specified `System.String` object.</summary>
  /// <param name="s">The `System.String` object containing the set of characters to encode.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The resulting number of bytes is greater than the maximum number that can be returned as an int.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET). -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The number of bytes produced by encoding the specified characters.</returns>
  public int GetByteCount(string s);

  /// <summary>Encodes a set of characters starting at the specified character pointer into a sequence of bytes that are stored starting at the specified byte pointer.</summary>
  /// <param name="chars">A pointer to the first character to encode.</param>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <param name="bytes">A pointer to the location at which to start writing the resulting sequence of bytes.</param>
  /// <param name="byteCount">The maximum number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null` (`Nothing`). -or- `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charCount` or `byteCount` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`byteCount` is less than the resulting number of bytes.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (see Character Encoding in .NET for fuller explanation). -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The actual number of bytes written at the location indicated by `bytes`.</returns>
  public int GetBytes(char* chars, int charCount, byte* bytes, int byteCount);

  /// <summary>Encodes a set of characters from the specified character array into the specified byte array.</summary>
  /// <param name="chars">The character array containing the set of characters to encode.</param>
  /// <param name="charIndex">The index of the first character to encode.</param>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <param name="bytes">The byte array to contain the resulting sequence of bytes.</param>
  /// <param name="byteIndex">The index at which to start writing the resulting sequence of bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null` (`Nothing`). -or- `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charIndex` or `charCount` or `byteIndex` is less than zero. -or- `charIndex` and `charCount` do not denote a valid range in `chars`. -or- `byteIndex` is not a valid index in `bytes`.</exception>
  /// <exception cref="T:System.ArgumentException">`bytes` does not have enough capacity from `byteIndex` to the end of the array to accommodate the resulting bytes.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (see Character Encoding in .NET for fuller explanation). -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The actual number of bytes written into `bytes`.</returns>
  public int GetBytes(char[] chars, int charIndex, int charCount, byte[] bytes, int byteIndex);

  /// <summary>Encodes a set of characters from the specified `System.String` into the specified byte array.</summary>
  /// <param name="s">The `System.String` containing the set of characters to encode.</param>
  /// <param name="charIndex">The index of the first character to encode.</param>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <param name="bytes">The byte array to contain the resulting sequence of bytes.</param>
  /// <param name="byteIndex">The index at which to start writing the resulting sequence of bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null` (`Nothing`). -or- `bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charIndex` or `charCount` or `byteIndex` is less than zero. -or- `charIndex` and `charCount` do not denote a valid range in `s`. -or- `byteIndex` is not a valid index in `bytes`.</exception>
  /// <exception cref="T:System.ArgumentException">`bytes` does not have enough capacity from `byteIndex` to the end of the array to accommodate the resulting bytes.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (see Character Encoding in .NET for fuller explanation). -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The actual number of bytes written into `bytes`.</returns>
  public int GetBytes(string s, int charIndex, int charCount, byte[] bytes, int byteIndex);

  /// <summary>Calculates the number of characters produced by decoding a sequence of bytes starting at the specified byte pointer.</summary>
  /// <param name="bytes">A pointer to the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero. -or- The resulting number of characters is greater than the maximum number that can be returned as an int.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET). -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes.</returns>
  public int GetCharCount(byte* bytes, int count);

  /// <summary>Calculates the number of characters produced by decoding a sequence of bytes from the specified byte array.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="index">The index of the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `bytes`. -or- The resulting number of characters is greater than the maximum number that can be returned as an int.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The number of characters produced by decoding the specified sequence of bytes.</returns>
  public int GetCharCount(byte[] bytes, int index, int count);

  /// <summary>Decodes a sequence of bytes starting at the specified byte pointer into a set of characters that are stored starting at the specified character pointer.</summary>
  /// <param name="bytes">A pointer to the first byte to decode.</param>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <param name="chars">A pointer to the location at which to start writing the resulting set of characters.</param>
  /// <param name="charCount">The maximum number of characters to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`). -or- `chars` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` or `charCount` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`charCount` is less than the resulting number of characters.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The actual number of characters written at the location indicated by `chars`.</returns>
  public int GetChars(byte* bytes, int byteCount, char* chars, int charCount);

  /// <summary>Decodes a sequence of bytes from the specified byte array into the specified character array.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="byteIndex">The index of the first byte to decode.</param>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <param name="chars">The character array to contain the resulting set of characters.</param>
  /// <param name="charIndex">The index at which to start writing the resulting set of characters.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`). -or- `chars` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteIndex` or `byteCount` or `charIndex` is less than zero. -or- `byteIndex` and `byteCount` do not denote a valid range in `bytes`. -or- `charIndex` is not a valid index in `chars`.</exception>
  /// <exception cref="T:System.ArgumentException">`chars` does not have enough capacity from `charIndex` to the end of the array to accommodate the resulting characters.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The actual number of characters written into `chars`.</returns>
  public int GetChars(byte[] bytes, int byteIndex, int byteCount, char[] chars, int charIndex);

  /// <summary>Obtains a decoder that converts a UTF-7 encoded sequence of bytes into a sequence of Unicode characters.</summary>
  /// <returns>A `System.Text.Decoder` that converts a UTF-7 encoded sequence of bytes into a sequence of Unicode characters.</returns>
  public Decoder GetDecoder();

  /// <summary>Obtains an encoder that converts a sequence of Unicode characters into a UTF-7 encoded sequence of bytes.</summary>
  /// <returns>A `System.Text.Encoder` that converts a sequence of Unicode characters into a UTF-7 encoded sequence of bytes.</returns>
  public Encoder GetEncoder();

  /// <summary>Returns the hash code for the current `System.Text.UTF7Encoding` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Calculates the maximum number of bytes produced by encoding the specified number of characters.</summary>
  /// <param name="charCount">The number of characters to encode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`charCount` is less than zero. -or- The resulting number of bytes is greater than the maximum number that can be returned as an int.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.EncoderFallback` is set to `System.Text.EncoderExceptionFallback`.</exception>
  /// <returns>The maximum number of bytes produced by encoding the specified number of characters.</returns>
  public int GetMaxByteCount(int charCount);

  /// <summary>Calculates the maximum number of characters produced by decoding the specified number of bytes.</summary>
  /// <param name="byteCount">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is less than zero. -or- The resulting number of characters is greater than the maximum number that can be returned as an int.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET) -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>The maximum number of characters produced by decoding the specified number of bytes.</returns>
  public int GetMaxCharCount(int byteCount);

  /// <summary>Decodes a range of bytes from a byte array into a string.</summary>
  /// <param name="bytes">The byte array containing the sequence of bytes to decode.</param>
  /// <param name="index">The index of the first byte to decode.</param>
  /// <param name="count">The number of bytes to decode.</param>
  /// <exception cref="T:System.ArgumentNullException">`bytes` is `null` (`Nothing`).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` and `count` do not denote a valid range in `bytes`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">A fallback occurred (for more information, see Character Encoding in .NET). -and- `System.Text.Encoding.DecoderFallback` is set to `System.Text.DecoderExceptionFallback`.</exception>
  /// <returns>A `System.String` containing the results of decoding the specified sequence of bytes.</returns>
  public string GetString(byte[] bytes, int index, int count);
}
