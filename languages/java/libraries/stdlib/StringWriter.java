import java.io.StringWriter;

/**
 * A character stream that collects its output in a string buffer, which can then be used to construct a string.
 */
public class StringWriter extends Writer {

  /**
   * Create a new string writer using the default initial string-buffer size.
   */
  public StringWriter();

  /**
   * Create a new string writer using the specified initial string-buffer size.
   * @param initialSize The number of `char` values that will fit into this buffer before it is automatically expanded
   * @throws IllegalArgumentException If `initialSize` is negative
   */
  public StringWriter(int initialSize);

  /**
   * Write a single character.
   */
  public void write(int c);

  /**
   * Write a portion of an array of characters.
   * @param cbuf Array of characters
   * @param off Offset from which to start writing characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given array
   */
  public void write(char[] cbuf, int off, int len);

  /**
   * Write a string.
   */
  public void write(String str);

  /**
   * Write a portion of a string.
   * @param str String to be written
   * @param off Offset from which to start writing characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given string
   */
  public void write(String str, int off, int len);

  /**
   * Appends the specified character sequence to this writer.
   * @param csq The character sequence to append. If `csq` is `null`, then the four characters `"null"` are appended to this writer.
   * @return This writer
   */
  public StringWriter append(CharSequence csq);

  /**
   * Appends a subsequence of the specified character sequence to this writer.
   * @param csq The character sequence from which a subsequence will be appended. If `csq` is `null`, then characters will be appended as if `csq` contained the four characters `"null"`.
   * @param start The index of the first character in the subsequence
   * @param end The index of the character following the last character in the subsequence
   * @return This writer
   * @throws IndexOutOfBoundsException If `start` or `end` are negative, `start` is greater than `end`, or `end` is greater than `csq.length()`
   */
  public StringWriter append(CharSequence csq, int start, int end);

  /**
   * Appends the specified character to this writer.
   * @param c The 16-bit character to append
   * @return This writer
   */
  public StringWriter append(char c);

  /**
   * Return the buffer's current value as a string.
   */
  public String toString();

  /**
   * Return the string buffer itself.
   * @return StringBuffer holding the current buffer value.
   */
  public StringBuffer getBuffer();

  /**
   * Flush the stream.
   */
  public void flush();

  /**
   * Closing a `StringWriter` has no effect.
   */
  public void close();
}
