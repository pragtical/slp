import java.io.LineNumberInputStream;

/**
 * This class is an input stream filter that provides the added functionality of keeping track of the current line number.
 */
public class LineNumberInputStream extends FilterInputStream {

  /**
   * Constructs a newline number input stream that reads its input from the specified input stream.
   * @param in the underlying input stream.
   */
  public LineNumberInputStream(InputStream in);

  /**
   * Reads the next byte of data from this input stream.
   * @return the next byte of data, or `-1` if the end of this stream is reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read();

  /**
   * Reads up to `len` bytes of data from this input stream into an array of bytes.
   * @param b the buffer into which the data is read.
   * @param off the start offset of the data.
   * @param len the maximum number of bytes read.
   * @return the total number of bytes read into the buffer, or `-1` if there is no more data because the end of this stream has been reached.
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Skips over and discards `n` bytes of data from this input stream.
   * @param n the number of bytes to be skipped.
   * @return the actual number of bytes skipped.
   * @throws IOException if an I/O error occurs.
   */
  public long skip(long n);

  /**
   * Sets the line number to the specified argument.
   * @param lineNumber the new line number.
   */
  public void setLineNumber(int lineNumber);

  /**
   * Returns the current line number.
   * @return the current line number.
   */
  public int getLineNumber();

  /**
   * Returns the number of bytes that can be read from this input stream without blocking.
   * @return the number of bytes that can be read from this input stream without blocking.
   * @throws IOException if an I/O error occurs.
   */
  public int available();

  /**
   * Marks the current position in this input stream.
   * @param readlimit the maximum limit of bytes that can be read before the mark position becomes invalid.
   */
  public void mark(int readlimit);

  /**
   * Repositions this stream to the position at the time the `mark` method was last called on this input stream.
   * @throws IOException if an I/O error occurs.
   */
  public void reset();
}
