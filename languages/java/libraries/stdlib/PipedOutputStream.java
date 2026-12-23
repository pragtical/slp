import java.io.PipedOutputStream;

/**
 * A piped output stream can be connected to a piped input stream to create a communications pipe.
 */
public class PipedOutputStream extends OutputStream {

  /**
   * Creates a piped output stream connected to the specified piped input stream.
   * @param snk The piped input stream to connect to.
   * @throws IOException if an I/O error occurs.
   */
  public PipedOutputStream(PipedInputStream snk);

  /**
   * Creates a piped output stream that is not yet connected to a piped input stream.
   */
  public PipedOutputStream();

  /**
   * Connects this piped output stream to a receiver.
   * @param snk the piped input stream to connect to.
   * @throws IOException if an I/O error occurs.
   */
  public void connect(PipedInputStream snk);

  /**
   * Writes the specified `byte` to the piped output stream.
   * @param b the `byte` to be written.
   * @throws IOException if the pipe is broken, `unconnected`, closed, or if an I/O error occurs.
   */
  public void write(int b);

  /**
   * Writes `len` bytes from the specified byte array starting at offset `off` to this piped output stream.
   * @throws IOException if the pipe is broken, `unconnected`, closed and `len` is greater than zero, or if an I/O error occurs.
   */
  public void write(byte[] b, int off, int len);

  /**
   * Flushes this output stream and forces any buffered output bytes to be written out.
   */
  public void flush();

  /**
   * Closes this piped output stream and releases any system resources associated with this stream.
   */
  public void close();
}
