import java.io.CharArrayWriter;

/**
 * This class implements a character buffer that can be used as a Writer.
 */
public class CharArrayWriter extends Writer {

  /**
   * Creates a new CharArrayWriter.
   */
  public CharArrayWriter();

  /**
   * Creates a new CharArrayWriter with the specified initial size.
   * @param initialSize an int specifying the initial buffer size.
   * @throws IllegalArgumentException if initialSize is negative
   */
  public CharArrayWriter(int initialSize);

  /**
   * Writes a character to the buffer.
   */
  public void write(int c);

  /**
   * Writes characters to the buffer.
   * @param c the data to be written
   * @param off the start offset in the data
   * @param len the number of chars that are written
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given array
   */
  public void write(char[] c, int off, int len);

  /**
   * Write a portion of a string to the buffer.
   * @param str String to be written from
   * @param off Offset from which to start reading characters
   * @param len Number of characters to be written
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given string
   */
  public void write(String str, int off, int len);

  /**
   * Writes the contents of the buffer to another character stream.
   * @param out the output stream to write to
   * @throws IOException If an I/O error occurs.
   */
  public void writeTo(Writer out);

  /**
   * Appends the specified character sequence to this writer.
   * @param csq The character sequence to append. If `csq` is `null`, then the four characters `"null"` are appended to this writer.
   * @return This writer
   */
  public CharArrayWriter append(CharSequence csq);

  /**
   * Appends a subsequence of the specified character sequence to this writer.
   * @param csq The character sequence from which a subsequence will be appended. If `csq` is `null`, then characters will be appended as if `csq` contained the four characters `"null"`.
   * @param start The index of the first character in the subsequence
   * @param end The index of the character following the last character in the subsequence
   * @return This writer
   * @throws IndexOutOfBoundsException If `start` or `end` are negative, `start` is greater than `end`, or `end` is greater than `csq.length()`
   */
  public CharArrayWriter append(CharSequence csq, int start, int end);

  /**
   * Appends the specified character to this writer.
   * @param c The 16-bit character to append
   * @return This writer
   */
  public CharArrayWriter append(char c);

  /**
   * Resets the buffer so that you can use it again without throwing away the already allocated buffer.
   */
  public void reset();

  /**
   * Returns a copy of the input data.
   * @return an array of chars copied from the input data.
   */
  public char[] toCharArray();

  /**
   * Returns the current size of the buffer.
   * @return an int representing the current size of the buffer.
   */
  public int size();

  /**
   * Converts input data to a string.
   * @return the string.
   */
  public String toString();

  /**
   * Flush the stream.
   */
  public void flush();

  /**
   * Close the stream.
   */
  public void close();
}
