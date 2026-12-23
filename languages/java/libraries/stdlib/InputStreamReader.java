import java.io.InputStreamReader;

/**
 * An InputStreamReader is a bridge from byte streams to character streams: It reads bytes and decodes them into characters using a specified `charset`.
 */
public class InputStreamReader extends Reader {

  /**
   * Creates an InputStreamReader that uses the `default charset`.
   * @param in An InputStream
   */
  public InputStreamReader(InputStream in);

  /**
   * Creates an InputStreamReader that uses the named charset.
   * @param in An InputStream
   * @param charsetName The name of a supported `charset`
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public InputStreamReader(InputStream in, String charsetName);

  /**
   * Creates an InputStreamReader that uses the given charset.
   * @param in An InputStream
   * @param cs A charset
   */
  public InputStreamReader(InputStream in, Charset cs);

  /**
   * Creates an InputStreamReader that uses the given charset decoder.
   * @param in An InputStream
   * @param dec A charset decoder
   */
  public InputStreamReader(InputStream in, CharsetDecoder dec);

  /**
   * Returns the name of the character encoding being used by this stream.
   * @return The historical name of this encoding, or `null` if the stream has been closed
   */
  public String getEncoding();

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
   * Reads a single character.
   * @return The character read, or -1 if the end of the stream has been reached
   * @throws IOException If an I/O error occurs
   */
  public int read();

  /**
   * Reads characters into a portion of an array.
   * @param cbuf Destination buffer
   * @param off Offset at which to start storing characters
   * @param len Maximum number of characters to read
   * @return The number of characters read, or -1 if the end of the stream has been reached
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `len` is greater than `cbuf.length - off`
   * @throws IOException If an I/O error occurs
   */
  public int read(char[] cbuf, int off, int len);

  /**
   * Tells whether this stream is ready to be read.
   * @throws IOException If an I/O error occurs
   */
  public boolean ready();

  /**
   * Closes the stream and releases any system resources associated with it.
   * @throws IOException If an I/O error occurs
   */
  public void close();
}
