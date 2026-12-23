using System.IO;

/// <summary>Reads primitive data types as binary values in a specific encoding.</summary>
public class BinaryReader {

  /// <summary>Exposes access to the underlying stream of the `System.IO.BinaryReader`.</summary>
  /// <returns>The underlying stream associated with the `BinaryReader`.</returns>
  public Stream BaseStream { get; }

  /// <summary>Initializes a new instance of the `System.IO.BinaryReader` class based on the specified stream and using UTF-8 encoding.</summary>
  /// <param name="input">The input stream.</param>
  /// <exception cref="T:System.ArgumentException">The stream does not support reading, is `null`, or is already closed.</exception>
  public BinaryReader(Stream input);

  /// <summary>Initializes a new instance of the `System.IO.BinaryReader` class based on the specified stream and character encoding.</summary>
  /// <param name="input">The input stream.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.ArgumentException">The stream does not support reading, is `null`, or is already closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`encoding` is `null`.</exception>
  public BinaryReader(Stream input, Encoding encoding);

  /// <summary>Initializes a new instance of the `System.IO.BinaryReader` class based on the specified stream and character encoding, and optionally leaves the stream open.</summary>
  /// <param name="input">The input stream.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after the `System.IO.BinaryReader` object is disposed; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">The stream does not support reading, is `null`, or is already closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`encoding` or `input` is `null`.</exception>
  public BinaryReader(Stream input, Encoding encoding, bool leaveOpen);

  /// <summary>Closes the current reader and the underlying stream.</summary>
  public void Close();

  /// <summary>Releases all resources used by the current instance of the `System.IO.BinaryReader` class.</summary>
  public void Dispose();

  /// <summary>Returns the next available character and does not advance the byte or character position.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">The current character cannot be decoded into the internal character buffer by using the `System.Text.Encoding` selected for the stream.</exception>
  /// <returns>The next available character, or -1 if no more characters are available or the stream does not support seeking.</returns>
  public int PeekChar();

  /// <summary>Reads characters from the underlying stream and advances the current position of the stream in accordance with the `Encoding` used and the specific character being read from the stream.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <returns>The next character from the input stream, or -1 if no characters are currently available.</returns>
  public int Read();

  /// <summary>Reads the specified number of bytes from the stream, starting from a specified point in the byte array.</summary>
  /// <param name="buffer">The buffer to read data into.</param>
  /// <param name="index">The starting point in the buffer at which to begin reading into the buffer.</param>
  /// <param name="count">The number of bytes to read.</param>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`. -or- The number of decoded characters to read is greater than `count`. This can happen if a Unicode decoder returns fallback characters or a surrogate pair.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The number of bytes read into `buffer`. This might be less than the number of bytes requested if that many bytes are not available, or it might be zero if the end of the stream is reached.</returns>
  public int Read(byte[] buffer, int index, int count);

  /// <summary>Reads the specified number of characters from the stream, starting from a specified point in the character array.</summary>
  /// <param name="buffer">The buffer to read data into.</param>
  /// <param name="index">The starting point in the buffer at which to begin reading into the buffer.</param>
  /// <param name="count">The number of characters to read.</param>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`. -or- The number of decoded characters to read is greater than `count`. This can happen if a Unicode decoder returns fallback characters or a surrogate pair.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The total number of characters read into the buffer. This might be less than the number of characters requested if that many characters are not currently available, or it might be zero if the end of the stream is reached.</returns>
  public int Read(char[] buffer, int index, int count);

  /// <summary>Reads a sequence of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current source.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or zero (0) if the end of the stream has been reached.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Reads, from the current stream, the same number of characters as the length of the provided buffer, writes them in the provided buffer, and advances the current position in accordance with the `Encoding` used and the specific character being read from the stream.</summary>
  /// <param name="buffer">A span of characters. When this method returns, the contents of this region are replaced by the characters read from the current source.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The total number of characters read into the buffer. This might be less than the number of characters requested if that many characters are not currently available, or it might be zero if the end of the stream is reached.</returns>
  public int Read(Span<char> buffer);

  /// <summary>Reads in a 32-bit integer in compressed format.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.FormatException">The stream is corrupted.</exception>
  /// <returns>A 32-bit integer in compressed format.</returns>
  public int Read7BitEncodedInt();

  /// <summary>Reads a number 7 bits at a time.</summary>
  /// <returns>The number that is read from this binary reader instance.</returns>
  public long Read7BitEncodedInt64();

  /// <summary>Reads a `Boolean` value from the current stream and advances the current position of the stream by one byte.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>`true` if the byte is nonzero; otherwise, `false`.</returns>
  public bool ReadBoolean();

  /// <summary>Reads the next byte from the current stream and advances the current position of the stream by one byte.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The next byte read from the current stream.</returns>
  public byte ReadByte();

  /// <summary>Reads the specified number of bytes from the current stream into a byte array and advances the current position by that number of bytes.</summary>
  /// <param name="count">The number of bytes to read. This value must be 0 or a non-negative number or an exception will occur.</param>
  /// <exception cref="T:System.ArgumentException">The number of decoded characters to read is greater than `count`. This can happen if a Unicode decoder returns fallback characters or a surrogate pair.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative.</exception>
  /// <returns>A byte array containing data read from the underlying stream. This might be less than the number of bytes requested if the end of the stream is reached.</returns>
  public byte[] ReadBytes(int count);

  /// <summary>Reads the next character from the current stream and advances the current position of the stream in accordance with the `Encoding` used and the specific character being read from the stream.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">A surrogate character was read.</exception>
  /// <returns>A character read from the current stream.</returns>
  public char ReadChar();

  /// <summary>Reads the specified number of characters from the current stream, returns the data in a character array, and advances the current position in accordance with the `Encoding` used and the specific character being read from the stream.</summary>
  /// <param name="count">The number of characters to read.</param>
  /// <exception cref="T:System.ArgumentException">The number of decoded characters to read is greater than `count`. This can happen if a Unicode decoder returns fallback characters or a surrogate pair.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative.</exception>
  /// <returns>A character array containing data read from the underlying stream. This might be less than the number of characters requested if the end of the stream is reached.</returns>
  public char[] ReadChars(int count);

  /// <summary>Reads a decimal value from the current stream and advances the current position of the stream by sixteen bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A decimal value read from the current stream.</returns>
  public decimal ReadDecimal();

  /// <summary>Reads an 8-byte floating point value from the current stream and advances the current position of the stream by eight bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>An 8-byte floating point value read from the current stream.</returns>
  public double ReadDouble();

  /// <summary>Reads bytes from the current stream and advances the position within the stream until the `buffer` is filled.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached before filling the `buffer`.</exception>
  public void ReadExactly(Span<byte> buffer);

  /// <summary>Reads a 2-byte floating point value from the current stream and advances the current position of the stream by two bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A 2-byte floating point value read from the current stream.</returns>
  public Half ReadHalf();

  /// <summary>Reads a 2-byte signed integer from the current stream and advances the current position of the stream by two bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A 2-byte signed integer read from the current stream.</returns>
  public short ReadInt16();

  /// <summary>Reads a 4-byte signed integer from the current stream and advances the current position of the stream by four bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A 4-byte signed integer read from the current stream.</returns>
  public int ReadInt32();

  /// <summary>Reads an 8-byte signed integer from the current stream and advances the current position of the stream by eight bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>An 8-byte signed integer read from the current stream.</returns>
  public long ReadInt64();

  /// <summary>Reads a signed byte from this stream and advances the current position of the stream by one byte.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A signed byte read from the current stream.</returns>
  public sbyte ReadSByte();

  /// <summary>Reads a 4-byte floating point value from the current stream and advances the current position of the stream by four bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A 4-byte floating point value read from the current stream.</returns>
  public float ReadSingle();

  /// <summary>Reads a string from the current stream. The string is prefixed with the length, encoded as an integer seven bits at a time.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>The string being read.</returns>
  public string ReadString();

  /// <summary>Reads a 2-byte unsigned integer from the current stream using little-endian encoding and advances the position of the stream by two bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A 2-byte unsigned integer read from this stream.</returns>
  public ushort ReadUInt16();

  /// <summary>Reads a 4-byte unsigned integer from the current stream and advances the position of the stream by four bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A 4-byte unsigned integer read from this stream.</returns>
  public uint ReadUInt32();

  /// <summary>Reads an 8-byte unsigned integer from the current stream and advances the position of the stream by eight bytes.</summary>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <returns>An 8-byte unsigned integer read from this stream.</returns>
  public ulong ReadUInt64();
}
