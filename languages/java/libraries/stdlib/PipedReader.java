import java.io.PipedReader;

/**
 * Piped character-input streams.
 */
public class PipedReader extends Reader {

  /**
   * Creates a `PipedReader` so that it is connected to the piped writer `src`.
   * @param src the stream to connect to.
   * @throws IOException if an I/O error occurs.
   */
  public PipedReader(PipedWriter src);

  /**
   * Creates a `PipedReader` so that it is connected to the piped writer `src` and uses the specified pipe size for the pipe's buffer.
   * @param src the stream to connect to.
   * @param pipeSize the size of the pipe's buffer.
   * @throws IOException if an I/O error occurs.
   * @throws IllegalArgumentException if `pipeSize <= 0`.
   */
  public PipedReader(PipedWriter src, int pipeSize);

  /**
   * Creates a `PipedReader` so that it is not yet `connected`.
   */
  public PipedReader();

  /**
   * Creates a `PipedReader` so that it is not yet `connected` and uses the specified pipe size for the pipe's buffer.
   * @param pipeSize the size of the pipe's buffer.
   * @throws IllegalArgumentException if `pipeSize <= 0`.
   */
  public PipedReader(int pipeSize);

  /**
   * Causes this piped reader to be connected to the piped writer `src`.
   * @param src The piped writer to connect to.
   * @throws IOException if an I/O error occurs.
   */
  public void connect(PipedWriter src);

  /**
   * Reads the next character of data from this piped stream.
   * @return the next character of data, or `-1` if the end of the stream is reached.
   * @throws IOException if the pipe is `broken`, `unconnected`, closed, or an I/O error occurs.
   */
  public int read();

  /**
   * Reads characters into a portion of an array.
   * @param cbuf Destination buffer
   * @param off Offset at which to start storing characters
   * @param len Maximum number of characters to read
   * @return The number of characters read, or -1 if the end of the stream has been reached
   * @throws IndexOutOfBoundsException If `off` is negative, or `len` is negative, or `len` is greater than `cbuf.length - off`
   * @throws IOException If an I/O error occurs
   */
  public int read(char[] cbuf, int off, int len);

  /**
   * Tell whether this stream is ready to be read.
   * @throws IOException if the pipe is `broken`, `unconnected`, or closed.
   */
  public boolean ready();

  /**
   * Closes this piped stream and releases any system resources associated with the stream.
   * @throws IOException if an I/O error occurs.
   */
  public void close();
}
