import java.security.DigestOutputStream;

/**
 * A transparent stream that updates the associated message digest using the bits going through the stream.
 */
public class DigestOutputStream extends FilterOutputStream {

  /**
   * Creates a digest output stream, using the specified output stream and message digest.
   * @param stream the output stream.
   * @param digest the message digest to associate with this stream.
   */
  public DigestOutputStream(OutputStream stream, MessageDigest digest);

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
   * Updates the message digest (if the digest function is on) using the specified byte, and in any case writes the byte to the output stream.
   * @param b the byte to be used for updating and writing to the output stream.
   * @throws IOException if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Updates the message digest (if the digest function is on) using the specified subarray, and in any case writes the subarray to the output stream.
   * @param b the array containing the subarray to be used for updating and writing to the output stream.
   * @param off the offset into `b` of the first byte to be updated and written.
   * @param len the number of bytes of data to be updated and written from `b`, starting at offset `off`.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Turns the digest function on or off.
   * @param on `true` to turn the digest function on, `false` to turn it off.
   */
  public void on(boolean on);

  /**
   * Prints a string representation of this digest output stream and its associated message digest object.
   */
  public String toString();
}
