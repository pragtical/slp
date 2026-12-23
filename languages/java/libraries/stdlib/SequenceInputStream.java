import java.io.SequenceInputStream;

/**
 * A `SequenceInputStream` represents the logical concatenation of other input streams.
 */
public class SequenceInputStream extends InputStream {

  /**
   * Initializes a newly created `SequenceInputStream` by remembering the argument, which must be an `Enumeration` that produces objects whose run-time type is `InputStream`.
   * @param e an enumeration of input streams.
   */
  public SequenceInputStream(Enumeration<? extends InputStream> e);

  /**
   * Initializes a newly created `SequenceInputStream` by remembering the two arguments, which will be read in order, first `s1` and then `s2`, to provide the bytes to be read from this `SequenceInputStream`.
   * @param s1 the first input stream to read.
   * @param s2 the second input stream to read.
   */
  public SequenceInputStream(InputStream s1, InputStream s2);

  /**
   * Returns an estimate of the number of bytes that can be read (or skipped over) from the current underlying input stream without blocking by the next invocation of a method for the current underlying input stream.
   * @return an estimate of the number of bytes that can be read (or skipped over) from the current underlying input stream without blocking or `0` if this input stream has been closed by invoking its `#close()` method
   */
  public int available();

  /**
   * Reads the next byte of data from the input stream.
   * @return the next byte of data, or `-1` if the end of the stream is reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read();

  /**
   * Reads up to `len` bytes of data from this input stream into an array of bytes.
   * @param b the buffer into which the data is read.
   * @param off the start offset in array `b` at which the data is written.
   * @param len the maximum number of bytes read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of the last contained stream has been reached.
   * @throws NullPointerException if the end of the last contained stream has not been reached and `b` is `null`.
   * @throws IndexOutOfBoundsException if the end of the last contained stream has not been reached and `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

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
