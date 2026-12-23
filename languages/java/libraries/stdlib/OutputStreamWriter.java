import java.io.OutputStreamWriter;

/**
 * An OutputStreamWriter is a bridge from character streams to byte streams: Characters written to it are encoded into bytes using a specified `charset`.
 */
public class OutputStreamWriter extends Writer {

  /**
   * Creates an OutputStreamWriter that uses the named charset.
   * @param out An OutputStream
   * @param charsetName The name of a supported `charset`
   * @throws UnsupportedEncodingException If the named encoding is not supported
   */
  public OutputStreamWriter(OutputStream out, String charsetName);

  /**
   * Creates an OutputStreamWriter that uses the default character encoding, or where `out` is a `PrintStream`, the charset used by the print stream.
   * @param out An OutputStream
   */
  public OutputStreamWriter(OutputStream out);

  /**
   * Creates an OutputStreamWriter that uses the given charset.
   * @param out An OutputStream
   * @param cs A charset
   */
  public OutputStreamWriter(OutputStream out, Charset cs);

  /**
   * Creates an OutputStreamWriter that uses the given charset encoder.
   * @param out An OutputStream
   * @param enc A charset encoder
   */
  public OutputStreamWriter(OutputStream out, CharsetEncoder enc);

  /**
   * Returns the name of the character encoding being used by this stream.
   * @return The historical name of this encoding, or possibly `null` if the stream has been closed
   */
  public String getEncoding();

  /**
   * Writes a single character.
   * @throws IOException If an I/O error occurs
   */
  public void write(int c);

  /**
   * Writes a portion of an array of characters.
   * @param cbuf Buffer of characters
   * @param off Offset from which to start writing characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given array
   * @throws IOException If an I/O error occurs
   */
  public void write(char[] cbuf, int off, int len);

  /**
   * Writes a portion of a string.
   * @param str A String
   * @param off Offset from which to start writing characters
   * @param len Number of characters to write
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given string
   * @throws IOException If an I/O error occurs
   */
  public void write(String str, int off, int len);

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
   * Appends the specified character sequence to this writer.
   * @param csq The character sequence to append. If `csq` is `null`, then the four characters `"null"` are appended to this writer.
   * @return This writer
   * @throws IOException If an I/O error occurs
   */
  public Writer append(CharSequence csq);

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
