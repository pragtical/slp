import java.io.PipedInputStream;

/**
 * A piped input stream should be connected to a piped output stream; the piped input stream then provides whatever data bytes are written to the piped output stream.
 */
public class PipedInputStream extends InputStream {

  /**
   * Creates a `PipedInputStream` so that it is connected to the piped output stream `src`.
   * @param src the stream to connect to.
   * @throws IOException if an I/O error occurs.
   */
  public PipedInputStream(PipedOutputStream src);

  /**
   * Creates a `PipedInputStream` so that it is connected to the piped output stream `src` and uses the specified pipe size for the pipe's buffer.
   * @param src the stream to connect to.
   * @param pipeSize the size of the pipe's buffer.
   * @throws IOException if an I/O error occurs.
   * @throws IllegalArgumentException if `pipeSize <= 0`.
   */
  public PipedInputStream(PipedOutputStream src, int pipeSize);

  /**
   * Creates a `PipedInputStream` so that it is not yet `connected`.
   */
  public PipedInputStream();

  /**
   * Creates a `PipedInputStream` so that it is not yet `connected` and uses the specified pipe size for the pipe's buffer.
   * @param pipeSize the size of the pipe's buffer.
   * @throws IllegalArgumentException if `pipeSize <= 0`.
   */
  public PipedInputStream(int pipeSize);

  /**
   * Causes this piped input stream to be connected to the piped output stream `src`.
   * @param src The piped output stream to connect to.
   * @throws IOException if an I/O error occurs.
   */
  public void connect(PipedOutputStream src);

  /**
   * Reads the next byte of data from this piped input stream.
   * @throws IOException if the pipe is `unconnected`, `broken`, closed, or if an I/O error occurs.
   */
  public int read();

  /**
   * Reads up to `len` bytes of data from this piped input stream into an array of bytes.
   * @throws IOException if the pipe is `broken`, `unconnected`, closed, or if an I/O error occurs.
   */
  public int read(byte[] b, int off, int len);

  /**
   * Returns the number of bytes that can be read from this input stream without blocking.
   * @return the number of bytes that can be read from this input stream without blocking, or `0` if this input stream has been closed by invoking its `#close()` method, or if the pipe is `unconnected`, or `broken`.
   */
  public int available();

  /**
   * Closes this input stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();
}
