import java.io.PushbackInputStream;

/**
 * A `PushbackInputStream` adds functionality to another input stream, namely the ability to "push back" or "unread" bytes, by storing pushed-back bytes in an internal buffer.
 */
public class PushbackInputStream extends FilterInputStream {

  /**
   * Creates a `PushbackInputStream` with a pushback buffer of the specified `size`, and saves its argument, the input stream `in`, for later use.
   * @param in the input stream from which bytes will be read.
   * @param size the size of the pushback buffer.
   * @throws IllegalArgumentException if `size <= 0`
   */
  public PushbackInputStream(InputStream in, int size);

  /**
   * Creates a `PushbackInputStream` with a 1-byte pushback buffer, and saves its argument, the input stream `in`, for later use.
   * @param in the input stream from which bytes will be read.
   */
  public PushbackInputStream(InputStream in);

  /**
   * Reads the next byte of data from this input stream.
   * @return the next byte of data, or `-1` if the end of the stream has been reached.
   * @throws IOException if this input stream has been closed by invoking its `#close()` method, or an I/O error occurs.
   */
  public int read();

  /**
   * Reads up to `len` bytes of data from this input stream into an array of bytes.
   * @param b the buffer into which the data is read.
   * @param off the start offset in the destination array `b`
   * @param len the maximum number of bytes read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the stream has been reached.
   * @throws NullPointerException If `b` is `null`.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   * @throws IOException if this input stream has been closed by invoking its `#close()` method, or an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Pushes back a byte by copying it to the front of the pushback buffer.
   * @param b the `int` value whose low-order byte is to be pushed back.
   * @throws IOException If there is not enough room in the pushback buffer for the byte, or this input stream has been closed by invoking its `#close()` method.
   */
  public void unread(int b);

  /**
   * Pushes back a portion of an array of bytes by copying it to the front of the pushback buffer.
   * @param b the byte array to push back.
   * @param off the start offset of the data.
   * @param len the number of bytes to push back.
   * @throws NullPointerException If `b` is `null`.
   * @throws IOException If there is not enough room in the pushback buffer for the specified number of bytes, or this input stream has been closed by invoking its `#close()` method.
   */
  public void unread(byte[] b, int off, int len);

  /**
   * Pushes back an array of bytes by copying it to the front of the pushback buffer.
   * @param b the byte array to push back
   * @throws NullPointerException If `b` is `null`.
   * @throws IOException If there is not enough room in the pushback buffer for the specified number of bytes, or this input stream has been closed by invoking its `#close()` method.
   */
  public void unread(byte[] b);

  /**
   * Returns an estimate of the number of bytes that can be read (or skipped over) from this input stream without blocking by the next invocation of a method for this input stream.
   * @return the number of bytes that can be read (or skipped over) from the input stream without blocking.
   * @throws IOException if this input stream has been closed by invoking its `#close()` method, or an I/O error occurs.
   */
  public int available();

  /**
   * Skips over and discards `n` bytes of data from this input stream.
   * @throws IOException if the stream has been closed by invoking its `#close()` method, `in.skip(n)` throws an IOException, or an I/O error occurs.
   */
  public long skip(long n);

  /**
   * Tests if this input stream supports the `mark` and `reset` methods, which it does not.
   * @return `false`, since this class does not support the `mark` and `reset` methods.
   */
  public boolean markSupported();

  /**
   * Marks the current position in this input stream.
   * @param readlimit the maximum limit of bytes that can be read before the mark position becomes invalid.
   */
  public void mark(int readlimit);

  /**
   * Repositions this stream to the position at the time the `mark` method was last called on this input stream.
   * @throws IOException if this method is invoked.
   */
  public void reset();

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();

  /**
   * Reads all bytes from this input stream and writes the bytes to the given output stream in the order that they are read.
   * @param out the output stream, non-null
   * @return the number of bytes transferred
   * @throws IOException if an I/O error occurs when reading or writing
   * @throws NullPointerException if `out` is `null`
   */
  public long transferTo(OutputStream out);
}
