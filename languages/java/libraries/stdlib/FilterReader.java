import java.io.FilterReader;

/**
 * Abstract class for reading filtered character streams.
 */
public class FilterReader extends Reader {

  /**
   * Reads a single character.
   * @throws IOException If an I/O error occurs
   */
  public int read();

  /**
   * Reads characters into a portion of an array.
   * @param cbuf Destination buffer
   * @param off Offset at which to start storing characters
   * @param len Maximum number of characters to read
   * @return The number of characters read, or -1 if the end of the stream has been reached
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `len` is greater than `cbuf.length - off`
   * @throws IOException If an I/O error occurs
   */
  public int read(char[] cbuf, int off, int len);

  /**
   * Skips characters.
   * @param n The number of characters to skip
   * @return The number of characters actually skipped
   * @throws IllegalArgumentException If `n` is negative.
   * @throws IOException If an I/O error occurs
   */
  public long skip(long n);

  /**
   * Tells whether this stream is ready to be read.
   * @throws IOException If an I/O error occurs
   */
  public boolean ready();

  /**
   * Tells whether this stream supports the mark() operation.
   */
  public boolean markSupported();

  /**
   * Marks the present position in the stream.
   * @throws IOException If an I/O error occurs
   */
  public void mark(int readAheadLimit);

  /**
   * Resets the stream.
   * @throws IOException If an I/O error occurs
   */
  public void reset();

  /**
   * Closes the stream and releases any system resources associated with it.
   * @throws IOException If an I/O error occurs
   */
  public void close();
}
