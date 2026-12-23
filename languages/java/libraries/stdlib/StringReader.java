import java.io.StringReader;

/**
 * A character stream whose source is a string.
 */
public class StringReader extends Reader {

  /**
   * Creates a new string reader.
   * @param s String providing the character stream.
   */
  public StringReader(String s);

  /**
   * Reads a single character.
   * @return The character read, or -1 if the end of the stream has been reached
   * @throws IOException If an I/O error occurs
   */
  public int read();

  /**
   * Reads characters into a portion of an array.
   */
  public int read(char[] cbuf, int off, int len);

  /**
   * Skips characters.
   */
  public long skip(long n);

  /**
   * Tells whether this stream is ready to be read.
   * @return True if the next read() is guaranteed not to block for input
   * @throws IOException If the stream is closed
   */
  public boolean ready();

  /**
   * Tells whether this stream supports the mark() operation, which it does.
   */
  public boolean markSupported();

  /**
   * Marks the present position in the stream.
   * @param readAheadLimit Limit on the number of characters that may be read while still preserving the mark. Because the stream's input comes from a string, there is no actual limit, so this argument must not be negative, but is otherwise ignored.
   * @throws IllegalArgumentException If `readAheadLimit < 0`
   * @throws IOException If an I/O error occurs
   */
  public void mark(int readAheadLimit);

  /**
   * Resets the stream to the most recent mark, or to the beginning of the string if it has never been marked.
   * @throws IOException If an I/O error occurs
   */
  public void reset();

  /**
   * Closes the stream and releases any system resources associated with it.
   */
  public void close();
}
