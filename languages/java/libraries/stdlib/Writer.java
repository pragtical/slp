import java.io.Writer;

/**
 * Abstract class for writing to character streams.
 */
public class Writer extends Appendable, Closeable, Flushable {

  /**
   * Returns a new `Writer` which discards all characters.
   * @return a `Writer` which discards all characters
   */
  public static Writer nullWriter();

  /**
   * Writes a single character.
   * @param c int specifying a character to be written
   * @throws IOException If an I/O error occurs
   */
  public void write(int c);

  /**
   * Writes an array of characters.
   * @param cbuf Array of characters to be written
   * @throws IOException If an I/O error occurs
   */
  public void write(char[] cbuf);

  /**
   * Writes a portion of an array of characters.
   * @param cbuf Array of characters
   * @param off Offset from which to start writing characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException Implementations should throw this exception if `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given array
   * @throws IOException If an I/O error occurs
   */
  public void write(char[] cbuf, int off, int len);

  /**
   * Writes a string.
   * @param str String to be written
   * @throws IOException If an I/O error occurs
   */
  public void write(String str);

  /**
   * Writes a portion of a string.
   * @param str A String
   * @param off Offset from which to start writing characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException Implementations should throw this exception if `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given string
   * @throws IOException If an I/O error occurs
   */
  public void write(String str, int off, int len);

  /**
   * Appends the specified character sequence to this writer.
   * @param csq The character sequence to append. If `csq` is `null`, then the four characters `"null"` are appended to this writer.
   * @return This writer
   * @throws IOException If an I/O error occurs
   */
  public Writer append(CharSequence csq);

  /**
   * Appends a subsequence of the specified character sequence to this writer.
   * @param csq The character sequence from which a subsequence will be appended. If `csq` is `null`, then characters will be appended as if `csq` contained the four characters `"null"`.
   * @param start The index of the first character in the subsequence
   * @param end The index of the character following the last character in the subsequence
   * @return This writer
   * @throws IndexOutOfBoundsException If `start` or `end` are negative, `start` is greater than `end`, or `end` is greater than `csq.length()`
   * @throws IOException If an I/O error occurs
   */
  public Writer append(CharSequence csq, int start, int end);

  /**
   * Appends the specified character to this writer.
   * @param c The 16-bit character to append
   * @return This writer
   * @throws IOException If an I/O error occurs
   */
  public Writer append(char c);

  /**
   * Flushes the stream.
   * @throws IOException If an I/O error occurs
   */
  public void flush();

  /**
   * Closes the stream, flushing it first.
   * @throws IOException If an I/O error occurs
   */
  public void close();
}
