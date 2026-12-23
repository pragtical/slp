import java.io.BufferedOutputStream;

/**
 * The class implements a buffered output stream.
 */
public class BufferedOutputStream extends FilterOutputStream {

  /**
   * Creates a new buffered output stream to write data to the specified underlying output stream.
   * @param out the underlying output stream.
   */
  public BufferedOutputStream(OutputStream out);

  /**
   * Creates a new buffered output stream to write data to the specified underlying output stream with the specified buffer size.
   * @param out the underlying output stream.
   * @param size the buffer size.
   * @throws IllegalArgumentException if size <= 0.
   */
  public BufferedOutputStream(OutputStream out, int size);

  /**
   * Writes the specified byte to this buffered output stream.
   * @param b the byte to be written.
   * @throws IOException if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to this buffered output stream.
   * @param b the data.
   * @param off the start offset in the data.
   * @param len the number of bytes to write.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Flushes this buffered output stream.
   * @throws IOException if an I/O error occurs.
   */
  public void flush();
}
