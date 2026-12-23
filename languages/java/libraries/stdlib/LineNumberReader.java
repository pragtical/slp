import java.io.LineNumberReader;

/**
 * A buffered character-input stream that keeps track of line numbers.
 */
public class LineNumberReader extends BufferedReader {

  /**
   * Create a new line-numbering reader, using the default input-buffer size.
   * @param in A Reader object to provide the underlying stream
   */
  public LineNumberReader(Reader in);

  /**
   * Create a new line-numbering reader, reading characters into a buffer of the given size.
   * @param in A Reader object to provide the underlying stream
   * @param sz An int specifying the size of the buffer
   */
  public LineNumberReader(Reader in, int sz);

  /**
   * Set the current line number.
   * @param lineNumber An int specifying the line number
   */
  public void setLineNumber(int lineNumber);

  /**
   * Get the current line number.
   * @return The current line number
   */
  public int getLineNumber();

  /**
   * Read a single character.
   * @return The character read, or -1 if the end of the stream has been reached
   * @throws IOException If an I/O error occurs
   */
  public int read();

  /**
   * Reads characters into a portion of an array.
   */
  public int read(char[] cbuf, int off, int len);

  /**
   * Read a line of text.
   * @return A String containing the contents of the line, not including any line termination characters, or `null` if the end of the stream has been reached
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
   * Mark the present position in the stream.
   * @param readAheadLimit Limit on the number of characters that may be read while still preserving the mark. After reading this many characters, attempting to reset the stream may fail.
   * @throws IOException If an I/O error occurs
   */
  public void mark(int readAheadLimit);

  /**
   * Reset the stream to the most recent mark.
   * @throws IOException If the stream has not been marked, or if the mark has been invalidated
   */
  public void reset();
}
