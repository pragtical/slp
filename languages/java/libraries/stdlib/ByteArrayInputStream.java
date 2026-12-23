import java.io.ByteArrayInputStream;

/**
 * A `ByteArrayInputStream` contains an internal buffer that contains bytes that may be read from the stream.
 */
public class ByteArrayInputStream extends InputStream {

  /**
   * Creates a `ByteArrayInputStream` so that it uses `buf` as its buffer array.
   * @param buf the input buffer.
   */
  public ByteArrayInputStream(byte[] buf);

  /**
   * Creates `ByteArrayInputStream` that uses `buf` as its buffer array.
   * @param buf the input buffer.
   * @param offset the offset in the buffer of the first byte to read.
   * @param length the maximum number of bytes to read from the buffer.
   */
  public ByteArrayInputStream(byte[] buf, int offset, int length);

  /**
   * Reads the next byte of data from this input stream.
   */
  public int read();

  /**
   * Reads up to `len` bytes of data into an array of bytes from this input stream.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Reads all remaining bytes from the input stream.
   * @return a byte array containing the bytes read from this input stream
   * @throws IOException if an I/O error occurs
   * @throws OutOfMemoryError if an array of the required size cannot be allocated.
   */
  public byte[] readAllBytes();

  /**
   * Reads the requested number of bytes from the input stream into the given byte array.
   * @param b the byte array into which the data is read
   * @param off the start offset in `b` at which the data is written
   * @param len the maximum number of bytes to read
   * @return the actual number of bytes read into the buffer
   * @throws IOException if an I/O error occurs
   * @throws NullPointerException if `b` is `null`
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   */
  public int readNBytes(byte[] b, int off, int len);

  /**
   * Reads all bytes from this input stream and writes the bytes to the given output stream in the order that they are read.
   * @param out the output stream, non-null
   * @return the number of bytes transferred
   * @throws IOException if an I/O error occurs when reading or writing
   * @throws NullPointerException if `out` is `null`
   */
  public long transferTo(OutputStream out);

  /**
   * Skips `n` bytes of input from this input stream.
   * @return the actual number of bytes skipped.
   */
  public long skip(long n);

  /**
   * Returns the number of remaining bytes that can be read (or skipped over) from this input stream.
   * @return the number of remaining bytes that can be read (or skipped over) from this input stream without blocking.
   */
  public int available();

  /**
   * Tests if this `InputStream` supports mark/reset.
   * @return true
   */
  public boolean markSupported();

  /**
   * Set the current marked position in the stream.
   */
  public void mark(int readAheadLimit);

  /**
   * Resets the buffer to the marked position.
   */
  public void reset();

  /**
   * Closing a `ByteArrayInputStream` has no effect.
   */
  public void close();
}
