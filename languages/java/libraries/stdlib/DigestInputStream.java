import java.security.DigestInputStream;

/**
 * A transparent stream that updates the associated message digest using the bits going through the stream.
 */
public class DigestInputStream extends FilterInputStream {

  /**
   * Creates a digest input stream, using the specified input stream and message digest.
   * @param stream the input stream.
   * @param digest the message digest to associate with this stream.
   */
  public DigestInputStream(InputStream stream, MessageDigest digest);

  /**
   * Returns the message digest associated with this stream.
   * @return the message digest associated with this stream.
   */
  public MessageDigest getMessageDigest();

  /**
   * Associates the specified message digest with this stream.
   * @param digest the message digest to be associated with this stream.
   */
  public void setMessageDigest(MessageDigest digest);

  /**
   * Reads a byte, and updates the message digest (if the digest function is on).
   * @return the byte read.
   * @throws IOException if an I/O error occurs.
   */
  public int read();

  /**
   * Reads into a byte array, and updates the message digest (if the digest function is on).
   * @param b the array into which the data is read.
   * @param off the starting offset into `b` of where the data should be placed.
   * @param len the maximum number of bytes to be read from the input stream into b, starting at offset `off`.
   * @return the actual number of bytes read. This is less than `len` if the end of the stream is reached prior to reading `len` bytes. -1 is returned if no bytes were read because the end of the stream had already been reached when the call was made.
   * @throws IOException if an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Turns the digest function on or off.
   * @param on `true` to turn the digest function on, `false` to turn it off.
   */
  public void on(boolean on);

  /**
   * Prints a string representation of this digest input stream and its associated message digest object.
   */
  public String toString();
}
