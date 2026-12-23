import java.io.PipedWriter;

/**
 * Piped character-output streams.
 */
public class PipedWriter extends Writer {

  /**
   * Creates a piped writer connected to the specified piped reader.
   * @param snk The piped reader to connect to.
   * @throws IOException if an I/O error occurs.
   */
  public PipedWriter(PipedReader snk);

  /**
   * Creates a piped writer that is not yet connected to a piped reader.
   */
  public PipedWriter();

  /**
   * Connects this piped writer to a receiver.
   * @param snk the piped reader to connect to.
   * @throws IOException if an I/O error occurs.
   */
  public void connect(PipedReader snk);

  /**
   * Writes the specified `char` to the piped output stream.
   * @param c the `char` to be written.
   * @throws IOException if the pipe is `broken`, `unconnected`, closed or an I/O error occurs.
   */
  public void write(int c);

  /**
   * Writes `len` characters from the specified character array starting at offset `off` to this piped output stream.
   * @param cbuf the data.
   * @param off the start offset in the data.
   * @param len the number of characters to write.
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `off + len` is negative or greater than the length of the given array
   * @throws IOException if the pipe is `broken`, `unconnected`, closed or an I/O error occurs.
   */
  public void write(char[] cbuf, int off, int len);

  /**
   * Flushes this output stream and forces any buffered output characters to be written out.
   * @throws IOException if the pipe is closed, or an I/O error occurs.
   */
  public void flush();

  /**
   * Closes this piped output stream and releases any system resources associated with this stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();
}
