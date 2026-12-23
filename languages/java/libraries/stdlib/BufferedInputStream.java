import java.io.BufferedInputStream;

/**
 * A `BufferedInputStream` adds functionality to another input stream-namely, the ability to buffer the input and to support the `mark` and `reset` methods.
 */
public class BufferedInputStream extends FilterInputStream {

  /**
   * Creates a `BufferedInputStream` and saves its argument, the input stream `in`, for later use.
   * @param in the underlying input stream.
   */
  public BufferedInputStream(InputStream in);

  /**
   * Creates a `BufferedInputStream` with the specified buffer size, and saves its argument, the input stream `in`, for later use.
   * @param in the underlying input stream.
   * @param size the buffer size.
   * @throws IllegalArgumentException if `size <= 0`.
   */
  public BufferedInputStream(InputStream in, int size);

  /**
   * See the general contract of the `read` method of `InputStream`.
   * @return the next byte of data, or `-1` if the end of the stream is reached.
   * @throws IOException if this input stream has been closed by invoking its `#close()` method, or an I/O error occurs.
   */
  public int read();

  /**
   * Reads bytes from this byte-input stream into the specified byte array, starting at the given offset.
   * @param b destination buffer.
   * @param off offset at which to start storing bytes.
   * @param len maximum number of bytes to read.
   * @return the number of bytes read, or `-1` if the end of the stream has been reached.
   * @throws IOException if this input stream has been closed by invoking its `#close()` method, or an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * See the general contract of the `skip` method of `InputStream`.
   * @throws IOException if this input stream has been closed by invoking its `#close()` method, `in.skip(n)` throws an IOException, or an I/O error occurs.
   */
  public long skip(long n);

  /**
   * Returns an estimate of the number of bytes that can be read (or skipped over) from this input stream without blocking by the next invocation of a method for this input stream.
   * @return an estimate of the number of bytes that can be read (or skipped over) from this input stream without blocking.
   * @throws IOException if this input stream has been closed by invoking its `#close()` method, or an I/O error occurs.
   */
  public int available();

  /**
   * See the general contract of the `mark` method of `InputStream`.
   * @param readlimit the maximum limit of bytes that can be read before the mark position becomes invalid.
   */
  public void mark(int readlimit);

  /**
   * See the general contract of the `reset` method of `InputStream`.
   * @throws IOException if this stream has not been marked or, if the mark has been invalidated, or the stream has been closed by invoking its `#close()` method, or an I/O error occurs.
   */
  public void reset();

  /**
   * Tests if this input stream supports the `mark` and `reset` methods.
   * @return a `boolean` indicating if this stream type supports the `mark` and `reset` methods.
   */
  public boolean markSupported();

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
