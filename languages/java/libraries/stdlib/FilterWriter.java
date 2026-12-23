import java.io.FilterWriter;

/**
 * Abstract class for writing filtered character streams.
 */
public class FilterWriter extends Writer {

  /**
   * Writes a single character.
   * @throws IOException If an I/O error occurs
   */
  public void write(int c);

  /**
   * Writes a portion of an array of characters.
   * @param cbuf Buffer of characters to be written
   * @param off Offset from which to start reading characters
   * @param len Number of characters to be written
   * @throws IndexOutOfBoundsException If the values of the `off` and `len` parameters cause the corresponding method of the underlying `Writer` to throw an `IndexOutOfBoundsException`
   * @throws IOException If an I/O error occurs
   */
  public void write(char[] cbuf, int off, int len);

  /**
   * Writes a portion of a string.
   * @param str String to be written
   * @param off Offset from which to start reading characters
   * @param len Number of characters to be written
   * @throws IndexOutOfBoundsException If the values of the `off` and `len` parameters cause the corresponding method of the underlying `Writer` to throw an `IndexOutOfBoundsException`
   * @throws IOException If an I/O error occurs
   */
  public void write(String str, int off, int len);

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
