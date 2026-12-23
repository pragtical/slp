import java.io.ByteArrayOutputStream;

/**
 * This class implements an output stream in which the data is written into a byte array.
 */
public class ByteArrayOutputStream extends OutputStream {

  /**
   * Creates a new `ByteArrayOutputStream`.
   */
  public ByteArrayOutputStream();

  /**
   * Creates a new `ByteArrayOutputStream`, with a buffer capacity of the specified size, in bytes.
   * @param size the initial size.
   * @throws IllegalArgumentException if size is negative.
   */
  public ByteArrayOutputStream(int size);

  /**
   * Writes the specified byte to this `ByteArrayOutputStream`.
   * @param b the byte to be written.
   */
  public void write(int b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to this `ByteArrayOutputStream`.
   * @throws NullPointerException if `b` is `null`.
   * @throws IndexOutOfBoundsException if `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   */
  public void write(byte[] b, int off, int len);

  /**
   * Writes the complete contents of the specified byte array to this `ByteArrayOutputStream`.
   * @param b the data.
   * @throws NullPointerException if `b` is `null`.
   */
  public void writeBytes(byte[] b);

  /**
   * Writes the complete contents of this `ByteArrayOutputStream` to the specified output stream argument, as if by calling the output stream's write method using `out.write(buf, 0, count)`.
   * @param out the output stream to which to write the data.
   * @throws NullPointerException if `out` is `null`.
   * @throws IOException if an I/O error occurs.
   */
  public void writeTo(OutputStream out);

  /**
   * Resets the `count` field of this `ByteArrayOutputStream` to zero, so that all currently accumulated output in the output stream is discarded.
   */
  public void reset();

  /**
   * Creates a newly allocated byte array.
   * @return the current contents of this output stream, as a byte array.
   */
  public byte[] toByteArray();

  /**
   * Returns the current size of the buffer.
   * @return the value of the `count` field, which is the number of valid bytes in this output stream.
   */
  public int size();

  /**
   * Converts the buffer's contents into a string decoding bytes using the default charset.
   * @return String decoded from the buffer's contents.
   */
  public String toString();

  /**
   * Converts the buffer's contents into a string by decoding the bytes using the named `charset`.
   * @param charsetName the name of a supported `charset`
   * @return String decoded from the buffer's contents.
   * @throws UnsupportedEncodingException If the named charset is not supported
   */
  public String toString(String charsetName);

  /**
   * Converts the buffer's contents into a string by decoding the bytes using the specified `charset`.
   * @param charset the `charset` to be used to decode the `bytes`
   * @return String decoded from the buffer's contents.
   */
  public String toString(Charset charset);

  /**
   * Creates a newly allocated string.
   * @param hibyte the high byte of each resulting Unicode character.
   * @return the current contents of the output stream, as a string.
   */
  public String toString(int hibyte);

  /**
   * Closing a `ByteArrayOutputStream` has no effect.
   */
  public void close();
}
