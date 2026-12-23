import java.io.BufferedReader;

/**
 * Reads text from a character-input stream, buffering characters so as to provide for the efficient reading of characters, arrays, and lines.
 */
public class BufferedReader extends Reader {

  /**
   * Creates a buffering character-input stream that uses an input buffer of the specified size.
   * @param in A Reader
   * @param sz Input-buffer size
   * @throws IllegalArgumentException If `sz <= 0`
   */
  public BufferedReader(Reader in, int sz);

  /**
   * Creates a buffering character-input stream that uses a default-sized input buffer.
   * @param in A Reader
   */
  public BufferedReader(Reader in);

  /**
   * Reads a single character.
   * @return The character read, as an integer in the range 0 to 65535 (`0x00-0xffff`), or -1 if the end of the stream has been reached
   * @throws IOException If an I/O error occurs
   */
  public int read();

  /**
   * Reads characters into a portion of an array.
   */
  public int read(char[] cbuf, int off, int len);

  /**
   * Reads a line of text.
   * @return A String containing the contents of the line, not including any line-termination characters, or null if the end of the stream has been reached without reading any characters
   * @throws IOException If an I/O error occurs
   */
  public String readLine();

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
   * Tells whether this stream supports the mark() operation, which it does.
   */
  public boolean markSupported();

  /**
   * Marks the present position in the stream.
   * @throws IllegalArgumentException If `readAheadLimit < 0`
   * @throws IOException If an I/O error occurs
   */
  public void mark(int readAheadLimit);

  /**
   * Resets the stream to the most recent mark.
   * @throws IOException If the stream has never been marked, or if the mark has been invalidated
   */
  public void reset();

  /**
   * Closes the stream and releases any system resources associated with it.
   * @throws IOException If an I/O error occurs
   */
  public void close();

  /**
   * Returns a `Stream`, the elements of which are lines read from this `BufferedReader`.
   * @return a `Stream<String>` providing the lines of text described by this `BufferedReader`
   */
  public Stream<String> lines();
}
