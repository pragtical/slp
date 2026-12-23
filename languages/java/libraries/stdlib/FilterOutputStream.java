import java.io.FilterOutputStream;

/**
 * This class is the superclass of all classes that filter output streams.
 */
public class FilterOutputStream extends OutputStream {

  /**
   * Creates an output stream filter built on top of the specified underlying output stream.
   * @param out the underlying output stream to be assigned to the field `this.out` for later use, or `null` if this instance is to be created without an underlying stream.
   */
  public FilterOutputStream(OutputStream out);

  /**
   * Writes the specified `byte` to this output stream.
   * @throws IOException if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Writes `b.length` bytes to this output stream.
   * @param b the data to be written.
   */
  public void write(byte[] b);

  /**
   * Writes `len` bytes from the specified `byte` array starting at offset `off` to this output stream.
   * @throws IOException if an I/O error occurs.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Flushes this output stream and forces any buffered output bytes to be written out to the stream.
   */
  public void flush();

  /**
   * Closes this output stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();
}
