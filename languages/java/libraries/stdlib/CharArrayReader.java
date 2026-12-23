import java.io.CharArrayReader;

/**
 * This class implements a character buffer that can be used as a character-input stream.
 */
public class CharArrayReader extends Reader {

  /**
   * Creates a CharArrayReader from the specified array of chars.
   * @param buf Input buffer (not copied)
   */
  public CharArrayReader(char[] buf);

  /**
   * Creates a CharArrayReader from the specified array of chars.
   * @throws IllegalArgumentException If `offset` is negative or greater than `buf.length`, or if `length` is negative, or if the sum of these two values is negative.
   * @param buf Input buffer (not copied)
   * @param offset Offset of the first char to read
   * @param length Number of chars to read
   */
  public CharArrayReader(char[] buf, int offset, int length);

  /**
   * Reads a single character.
   * @throws IOException If an I/O error occurs
   */
  public int read();

  /**
   * Reads characters into a portion of an array.
   */
  public int read(char[] cbuf, int off, int len);

  /**
   * Attempts to read characters into the specified character buffer.
   * @param target the buffer to read characters into
   * @return The number of characters added to the buffer, possibly zero, or -1 if this source of characters is at its end
   * @throws IOException if an I/O error occurs
   * @throws NullPointerException if target is null
   * @throws java.nio.ReadOnlyBufferException if target is a read only buffer, even if its length is zero
   */
  public int read(CharBuffer target);

  /**
   * Skips characters.
   */
  public long skip(long n);

  /**
   * Tells whether this stream is ready to be read.
   * @throws IOException If an I/O error occurs
   */
  public boolean ready();

  /**
   * Tells whether this stream supports the mark() operation, which it does.
   */
  public boolean markSupported();

  /**
   * Marks the present position in the stream.
   * @param readAheadLimit Limit on the number of characters that may be read while still preserving the mark. Because the stream's input comes from a character array, there is no actual limit; hence this argument is ignored.
   * @throws IOException If an I/O error occurs
   */
  public void mark(int readAheadLimit);

  /**
   * Resets the stream to the most recent mark, or to the beginning if it has never been marked.
   * @throws IOException If an I/O error occurs
   */
  public void reset();

  /**
   * Closes the stream and releases any system resources associated with it.
   */
  public void close();
}
