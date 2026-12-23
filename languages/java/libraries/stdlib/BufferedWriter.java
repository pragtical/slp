import java.io.BufferedWriter;

/**
 * Writes text to a character-output stream, buffering characters so as to provide for the efficient writing of single characters, arrays, and strings.
 */
public class BufferedWriter extends Writer {

  /**
   * Creates a buffered character-output stream that uses a default-sized output buffer.
   * @param out A Writer
   */
  public BufferedWriter(Writer out);

  /**
   * Creates a new buffered character-output stream that uses an output buffer of the given size.
   * @param out A Writer
   * @param sz Output-buffer size, a positive integer
   * @throws IllegalArgumentException If `sz <= 0`
   */
  public BufferedWriter(Writer out, int sz);

  /**
   * Writes a single character.
   * @throws IOException If an I/O error occurs
   */
  public void write(int c);

  /**
   * Writes a portion of an array of characters.
   * @param cbuf A character array
   * @param off Offset from which to start reading characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given array
   * @throws IOException If an I/O error occurs
   */
  public void write(char[] cbuf, int off, int len);

  /**
   * Writes a portion of a String.
   * @param s String to be written
   * @param off Offset from which to start reading characters
   * @param len Number of characters to be written
   * @throws IndexOutOfBoundsException If `off` is negative, or `off + len` is greater than the length of the given string
   * @throws IOException If an I/O error occurs
   */
  public void write(String s, int off, int len);

  /**
   * Writes a line separator.
   * @throws IOException If an I/O error occurs
   */
  public void newLine();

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
