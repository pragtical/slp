using System.IO;

/// <summary>Writes primitive types in binary to a stream and supports writing strings in a specific encoding.</summary>
public class BinaryWriter {

  /// <summary>Specifies a `System.IO.BinaryWriter` with no backing store.</summary>
  public static BinaryWriter Null;

  /// <summary>Gets the underlying stream of the `System.IO.BinaryWriter`.</summary>
  /// <returns>The underlying stream associated with the `BinaryWriter`.</returns>
  public Stream BaseStream { get; }

  /// <summary>Initializes a new instance of the `System.IO.BinaryWriter` class based on the specified stream and using UTF-8 encoding.</summary>
  /// <param name="output">The output stream.</param>
  /// <exception cref="T:System.ArgumentException">The stream does not support writing or is already closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`output` is `null`.</exception>
  public BinaryWriter(Stream output);

  /// <summary>Initializes a new instance of the `System.IO.BinaryWriter` class based on the specified stream and character encoding.</summary>
  /// <param name="output">The output stream.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.ArgumentException">The stream does not support writing or is already closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`output` or `encoding` is `null`.</exception>
  public BinaryWriter(Stream output, Encoding encoding);

  /// <summary>Initializes a new instance of the `System.IO.BinaryWriter` class based on the specified stream and character encoding, and optionally leaves the stream open.</summary>
  /// <param name="output">The output stream.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after the `System.IO.BinaryWriter` object is disposed; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">The stream does not support writing or is already closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`output` or `encoding` is `null`.</exception>
  public BinaryWriter(Stream output, Encoding encoding, bool leaveOpen);

  /// <summary>Closes the current `System.IO.BinaryWriter` and the underlying stream.</summary>
  public void Close();

  /// <summary>Releases all resources used by the current instance of the `System.IO.BinaryWriter` class.</summary>
  public void Dispose();

  /// <summary>Asynchronously releases all resources used by the current instance of the `System.IO.BinaryWriter` class.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Clears all buffers for the current writer and causes any buffered data to be written to the underlying device.</summary>
  public void Flush();

  /// <summary>Sets the position within the current stream.</summary>
  /// <param name="offset">A byte offset relative to `origin`.</param>
  /// <param name="origin">A field of `System.IO.SeekOrigin` indicating the reference point from which the new position is to be obtained.</param>
  /// <exception cref="T:System.IO.IOException">The file pointer was moved to an invalid location.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.IO.SeekOrigin` value is invalid.</exception>
  /// <returns>The position with the current stream.</returns>
  public long Seek(int offset, SeekOrigin origin);

  /// <summary>Writes a one-byte `Boolean` value to the current stream, with 0 representing `false` and 1 representing `true`.</summary>
  /// <param name="value">The `Boolean` value to write (0 or 1).</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(bool value);

  /// <summary>Writes an unsigned byte to the current stream and advances the stream position by one byte.</summary>
  /// <param name="value">The unsigned byte to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(byte value);

  /// <summary>Writes a byte array to the underlying stream.</summary>
  /// <param name="buffer">A byte array containing the data to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  public void Write(byte[] buffer);

  /// <summary>Writes a region of a byte array to the current stream.</summary>
  /// <param name="buffer">A byte array containing the data to write.</param>
  /// <param name="index">The index of the first byte to read from `buffer` and to write to the stream.</param>
  /// <param name="count">The number of bytes to read from `buffer` and to write to the stream.</param>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(byte[] buffer, int index, int count);

  /// <summary>Writes a Unicode character to the current stream and advances the current position of the stream in accordance with the `Encoding` used and the specific characters being written to the stream.</summary>
  /// <param name="ch">The non-surrogate, Unicode character to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.ArgumentException">`ch` is a single surrogate character.</exception>
  public void Write(char ch);

  /// <summary>Writes a character array to the current stream and advances the current position of the stream in accordance with the `Encoding` used and the specific characters being written to the stream.</summary>
  /// <param name="chars">A character array containing the data to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  public void Write(char[] chars);

  /// <summary>Writes a section of a character array to the current stream, and advances the current position of the stream in accordance with the `Encoding` used and perhaps the specific characters being written to the stream.</summary>
  /// <param name="chars">A character array containing the data to write.</param>
  /// <param name="index">The index of the first character to read from `chars` and to write to the stream.</param>
  /// <param name="count">The number of characters to read from `chars` and to write to the stream.</param>
  /// <exception cref="T:System.ArgumentException">The buffer length minus `index` is less than `count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(char[] chars, int index, int count);

  /// <summary>Writes a decimal value to the current stream and advances the stream position by sixteen bytes.</summary>
  /// <param name="value">The decimal value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(decimal value);

  /// <summary>Writes an eight-byte floating-point value to the current stream and advances the stream position by eight bytes.</summary>
  /// <param name="value">The eight-byte floating-point value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(double value);

  /// <summary>Writes a two-byte floating-point value to the current stream and advances the stream position by two bytes.</summary>
  /// <param name="value">The two-byte floating-point value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(Half value);

  /// <summary>Writes a two-byte signed integer to the current stream and advances the stream position by two bytes.</summary>
  /// <param name="value">The two-byte signed integer to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(short value);

  /// <summary>Writes a four-byte signed integer to the current stream and advances the stream position by four bytes.</summary>
  /// <param name="value">The four-byte signed integer to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(int value);

  /// <summary>Writes an eight-byte signed integer to the current stream and advances the stream position by eight bytes.</summary>
  /// <param name="value">The eight-byte signed integer to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(long value);

  /// <summary>Writes a span of bytes to the current stream.</summary>
  /// <param name="buffer">The span of bytes to write.</param>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Writes a span of characters to the current stream, and advances the current position of the stream in accordance with the `Encoding` used and perhaps the specific characters being written to the stream.</summary>
  /// <param name="chars">A span of chars to write.</param>
  public void Write(ReadOnlySpan<char> chars);

  /// <summary>Writes a signed byte to the current stream and advances the stream position by one byte.</summary>
  /// <param name="value">The signed byte to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(sbyte value);

  /// <summary>Writes a four-byte floating-point value to the current stream and advances the stream position by four bytes.</summary>
  /// <param name="value">The four-byte floating-point value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(float value);

  /// <summary>Writes a length-prefixed string to this stream in the current encoding of the `System.IO.BinaryWriter`, and advances the current position of the stream in accordance with the encoding used and the specific characters being written to the stream.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(string value);

  /// <summary>Writes a two-byte unsigned integer to the current stream and advances the stream position by two bytes.</summary>
  /// <param name="value">The two-byte unsigned integer to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(ushort value);

  /// <summary>Writes a four-byte unsigned integer to the current stream and advances the stream position by four bytes.</summary>
  /// <param name="value">The four-byte unsigned integer to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(uint value);

  /// <summary>Writes an eight-byte unsigned integer to the current stream and advances the stream position by eight bytes.</summary>
  /// <param name="value">The eight-byte unsigned integer to write.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Write(ulong value);

  /// <summary>Writes a 32-bit integer in a compressed format.</summary>
  /// <param name="value">The 32-bit integer to be written.</param>
  /// <exception cref="T:System.IO.EndOfStreamException">The end of the stream is reached.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed.</exception>
  public void Write7BitEncodedInt(int value);

  /// <summary>Writes out a number 7 bits at a time.</summary>
  /// <param name="value">The value to write.</param>
  public void Write7BitEncodedInt64(long value);
}
