import java.io.FilterInputStream;

/**
 * A `FilterInputStream` wraps some other input stream, which it uses as its basic source of data, possibly transforming the data along the way or providing additional functionality.
 */
public class FilterInputStream extends InputStream {

  /**
   * Reads the next byte of data from the input stream.
   * @return the next byte of data, or `-1` if the end of the stream is reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read();

  /**
   * Reads up to `b.length` bytes of data from this input stream into an array of bytes.
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b);

  /**
   * Reads up to `len` bytes of data from this input stream into an array of bytes.
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Skips over and discards `n` bytes of data from the input stream.
   * @return the actual number of bytes skipped.
   * @throws IOException if `in.skip(n)` throws an IOException.
   */
  public long skip(long n);

  /**
   * Returns an estimate of the number of bytes that can be read (or skipped over) from this input stream without blocking by the next caller of a method for this input stream.
   * @return an estimate of the number of bytes that can be read (or skipped over) from this input stream without blocking.
   */
  public int available();

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();

  /**
   * Marks the current position in this input stream.
   */
  public void mark(int readlimit);

  /**
   * Repositions this stream to the position at the time the `mark` method was last called on this input stream.
   */
  public void reset();

  /**
   * Tests if this input stream supports the `mark` and `reset` methods.
   * @return `true` if this stream type supports the `mark` and `reset` method; `false` otherwise.
   */
  public boolean markSupported();
}
