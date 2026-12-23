import javax.crypto.CipherOutputStream;

/**
 * A `CipherOutputStream` is composed of an `OutputStream` and a `Cipher` object so that write() methods first process the data before writing them out to the underlying `OutputStream`.
 */
public class CipherOutputStream extends FilterOutputStream {

  /**
   * Constructs a `CipherOutputStream` from an `OutputStream` and a `Cipher` object.
   * @param os the `OutputStream` object
   * @param c an initialized `Cipher` object
   */
  public CipherOutputStream(OutputStream os, Cipher c);

  /**
   * Writes the specified byte to this output stream.
   * @param b the `byte`.
   * @throws IOException if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Writes `b.length` bytes from the specified byte array to this output stream.
   * @param b the data.
   * @throws NullPointerException if `b` is `null`.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to this output stream.
   * @param b the data.
   * @param off the start offset in the data.
   * @param len the number of bytes to write.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Flushes this output stream by forcing any buffered output bytes that have already been processed by the encapsulated `Cipher` object to be written out.
   * @throws IOException if an I/O error occurs.
   */
  public void flush();

  /**
   * Closes this output stream and releases any system resources associated with this stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();
}
