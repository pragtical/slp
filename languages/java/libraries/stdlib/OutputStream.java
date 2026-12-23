import java.io.OutputStream;

/**
 * This abstract class is the superclass of all classes representing an output stream of bytes.
 */
public class OutputStream extends Closeable, Flushable {

  /**
   * Returns a new `OutputStream` which discards all bytes.
   * @return an `OutputStream` which discards all bytes
   */
  public static OutputStream nullOutputStream();

  /**
   * Writes the specified byte to this output stream.
   * @param b the `byte`.
   * @throws IOException if an I/O error occurs. In particular, an `IOException` may be thrown if the output stream has been closed.
   */
  public void write(int b);

  /**
   * Writes `b.length` bytes from the specified byte array to this output stream.
   * @param b the data.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to this output stream.
   * @param b the data.
   * @param off the start offset in the data.
   * @param len the number of bytes to write.
   * @throws IOException if an I/O error occurs. In particular, an `IOException` is thrown if the output stream is closed.
   * @throws IndexOutOfBoundsException If `off` is negative, `len` is negative, or `len` is greater than `b.length - off`
   */
  public void write(byte[] b, int off, int len);

  /**
   * Flushes this output stream and forces any buffered output bytes to be written out.
   * @throws IOException if an I/O error occurs.
   */
  public void flush();

  /**
   * Closes this output stream and releases any system resources associated with this stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();
}
