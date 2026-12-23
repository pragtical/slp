using System.Text;

/// <summary>Provides extension methods for the encoding types, such as `System.Text.Encoding`, `System.Text.Encoder`, and `System.Text.Decoder`.</summary>
public class EncodingExtensions {

  /// <summary>Converts a `System.Buffers.ReadOnlySequence` to UTF-16 encoded characters and writes the result to `writer`.</summary>
  /// <param name="decoder">The decoder instance that can convert bytes to `char` values.</param>
  /// <param name="bytes">A sequence of bytes to decode.</param>
  /// <param name="writer">The buffer to which the decoded characters will be written.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise `false`.</param>
  /// <param name="charsUsed">When this method returns, contains the count of characters that were written to `writer`.</param>
  /// <param name="completed">When this method returns, contains `true` if `decoder` contains no partial internal state; otherwise, `false`. If `flush` is `true`, this will always be set to `true` when the method returns.</param>
  /// <exception cref="T:System.Text.DecoderFallbackException">`bytes` contains data that cannot be decoded and `decoder` is configured to throw when such data is seen.</exception>
  public static void Convert(Decoder decoder, in ReadOnlySequence<byte> bytes, IBufferWriter<char> writer, bool flush, out long charsUsed, out bool completed);

  /// <summary>Converts a `System.ReadOnlySpan` to chars using `decoder` and writes the result to `writer`.</summary>
  /// <param name="decoder">The decoder instance that can convert bytes to `char` values.</param>
  /// <param name="bytes">A sequence of bytes to decode.</param>
  /// <param name="writer">The buffer to which the decoded chars will be written.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise `false`.</param>
  /// <param name="charsUsed">When this method returns, contains the count of `char`s which were written to `writer`.</param>
  /// <param name="completed">When this method returns, contains `true` if `decoder` contains no partial internal state; otherwise, `false`. If `flush` is `true`, this will always be set to `true` when the method returns.</param>
  /// <exception cref="T:System.Text.DecoderFallbackException">`bytes` contains data that cannot be encoded and `decoder` is configured to throw when such data is seen.</exception>
  public static void Convert(Decoder decoder, ReadOnlySpan<byte> bytes, IBufferWriter<char> writer, bool flush, out long charsUsed, out bool completed);

  /// <summary>Converts a `System.Buffers.ReadOnlySequence` to encoded bytes and writes the result to `writer`.</summary>
  /// <param name="encoder">The encoder instance that can convert `char` values to bytes.</param>
  /// <param name="chars">A sequence of characters to encode.</param>
  /// <param name="writer">The buffer to which the encoded bytes will be written.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise `false`.</param>
  /// <param name="bytesUsed">When this method returns, contains the count of `byte`s which were written to `writer`.</param>
  /// <param name="completed">When this method returns, contains `true` if all input up until `bytesUsed` was converted; otherwise, `false`. If `flush` is `true`, this will always be set to `true` when the method returns.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">`chars` contains data that cannot be encoded and `encoder` is configured to throw when such data is seen.</exception>
  public static void Convert(Encoder encoder, in ReadOnlySequence<char> chars, IBufferWriter<byte> writer, bool flush, out long bytesUsed, out bool completed);

  /// <summary>Converts a `System.ReadOnlySpan` to bytes using `encoder` and writes the result to `writer`.</summary>
  /// <param name="encoder">The encoder instance that can convert `char` values to bytes.</param>
  /// <param name="chars">A sequence of characters to encode.</param>
  /// <param name="writer">The buffer to which the encoded bytes will be written.</param>
  /// <param name="flush">`true` to indicate no further data is to be converted; otherwise `false`.</param>
  /// <param name="bytesUsed">When this method returns, contains the count of `byte`s which were written to `writer`.</param>
  /// <param name="completed">When this method returns, contains `true` if `encoder` contains no partial internal state; otherwise, `false`. If `flush` is `true`, this will always be set to `true` when the method returns.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">`chars` contains data that cannot be encoded and `encoder` is configured to throw when such data is seen.</exception>
  public static void Convert(Encoder encoder, ReadOnlySpan<char> chars, IBufferWriter<byte> writer, bool flush, out long bytesUsed, out bool completed);

  /// <summary>Encodes the specified `System.Buffers.ReadOnlySequence` into a `System.Byte` array using the specified `System.Text.Encoding`.</summary>
  /// <param name="encoding">The encoding that represents how the data in `chars` should be encoded.</param>
  /// <param name="chars">The sequence to encode to bytes.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">`chars` contains data that cannot be encoded and `encoding` is configured to throw when such data is seen.</exception>
  /// <returns>A `System.Byte` array that represents the encoded contents of `chars`.</returns>
  public static byte[] GetBytes(Encoding encoding, in ReadOnlySequence<char> chars);

  /// <summary>Decodes the specified `System.Buffers.ReadOnlySequence` to `byte`s using the specified `System.Text.Encoding` and writes the result to `writer`.</summary>
  /// <param name="encoding">The encoding that represents how the data in `chars` should be encoded.</param>
  /// <param name="chars">The `System.Buffers.ReadOnlySequence` whose contents should be encoded.</param>
  /// <param name="writer">The buffer to which the encoded bytes will be written.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">`chars` contains data that cannot be encoded and `encoding` is configured to throw when such data is seen.</exception>
  /// <returns>The number of bytes written to `writer`.</returns>
  public static long GetBytes(Encoding encoding, in ReadOnlySequence<char> chars, IBufferWriter<byte> writer);

  /// <summary>Encodes the specified `System.Buffers.ReadOnlySequence` to `byte`s using the specified `System.Text.Encoding` and outputs the result to `bytes`.</summary>
  /// <param name="encoding">The encoding that represents how the data in `chars` should be encoded.</param>
  /// <param name="chars">The sequence to encode to bytes.</param>
  /// <param name="bytes">The destination buffer to which the encoded bytes will be written.</param>
  /// <exception cref="T:System.ArgumentException">`bytes` is not large enough to contain the encoded form of `chars`.</exception>
  /// <exception cref="T:System.Text.EncoderFallbackException">`chars` contains data that cannot be encoded and `encoding` is configured to throw when such data is seen.</exception>
  /// <returns>The number of bytes written to `bytes`.</returns>
  public static int GetBytes(Encoding encoding, in ReadOnlySequence<char> chars, Span<byte> bytes);

  /// <summary>Encodes the specified `System.ReadOnlySpan` to `byte`s using the specified `System.Text.Encoding` and writes the result to `writer`.</summary>
  /// <param name="encoding">The encoding that represents how the data in `chars` should be encoded.</param>
  /// <param name="chars">The sequence to encode to bytes.</param>
  /// <param name="writer">The buffer to which the encoded bytes will be written.</param>
  /// <exception cref="T:System.Text.EncoderFallbackException">`chars` contains data that cannot be encoded and `encoding` is configured to throw when such data is seen.</exception>
  /// <returns>The number of bytes written to `writer`.</returns>
  public static long GetBytes(Encoding encoding, ReadOnlySpan<char> chars, IBufferWriter<byte> writer);

  /// <summary>Decodes the specified `System.Buffers.ReadOnlySequence` to `char`s using the specified `System.Text.Encoding` and writes the result to `writer`.</summary>
  /// <param name="encoding">The encoding that represents how the data in `bytes` should be decoded.</param>
  /// <param name="bytes">The sequence whose bytes should be decoded.</param>
  /// <param name="writer">The buffer to which the decoded chars will be written.</param>
  /// <exception cref="T:System.Text.DecoderFallbackException">`bytes` contains data that cannot be decoded and `encoding` is configured to throw when such data is seen.</exception>
  /// <returns>The number of chars written to `writer`.</returns>
  public static long GetChars(Encoding encoding, in ReadOnlySequence<byte> bytes, IBufferWriter<char> writer);

  /// <summary>Decodes the specified `System.Buffers.ReadOnlySequence` to `char`s using the specified `System.Text.Encoding` and outputs the result to `chars`.</summary>
  /// <param name="encoding">The encoding that represents how the data in `bytes` is encoded.</param>
  /// <param name="bytes">The sequence to decode to characters.</param>
  /// <param name="chars">The destination buffer to which the decoded characters will be written.</param>
  /// <exception cref="T:System.ArgumentException">`chars` is not large enough to contain the encoded form of `bytes`.</exception>
  /// <exception cref="T:System.Text.DecoderFallbackException">`bytes` contains data that cannot be decoded and `encoding` is configured to throw when such data is seen.</exception>
  /// <returns>The number of chars written to `chars`.</returns>
  public static int GetChars(Encoding encoding, in ReadOnlySequence<byte> bytes, Span<char> chars);

  /// <summary>Decodes the specified `System.ReadOnlySpan` to `char`s using the specified `System.Text.Encoding` and writes the result to `writer`.</summary>
  /// <param name="encoding">The encoding that represents how the data in `bytes` should be decoded.</param>
  /// <param name="bytes">The span of bytes to decode.</param>
  /// <param name="writer">The buffer to which the decoded chars will be written.</param>
  /// <exception cref="T:System.Text.DecoderFallbackException">`bytes` contains data that cannot be decoded and `encoding` is configured to throw when such data is seen.</exception>
  /// <returns>The number of chars written to `writer`.</returns>
  public static long GetChars(Encoding encoding, ReadOnlySpan<byte> bytes, IBufferWriter<char> writer);

  /// <summary>Decodes the specified `System.Buffers.ReadOnlySequence` into a `System.String` using the specified `System.Text.Encoding`.</summary>
  /// <param name="encoding">The encoding that represents how the data in `bytes` is encoded.</param>
  /// <param name="bytes">The sequence to decode into characters.</param>
  /// <exception cref="T:System.Text.DecoderFallbackException">`bytes` contains data that cannot be decoded and `encoding` is configured to throw when such data is seen.</exception>
  /// <returns>The decoded contents of `bytes`.</returns>
  public static string GetString(Encoding encoding, in ReadOnlySequence<byte> bytes);
}
