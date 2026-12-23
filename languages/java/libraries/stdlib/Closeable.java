import java.io.Closeable;

/**
 * A `Closeable` is a source or destination of data that can be closed.
 */
public interface Closeable extends AutoCloseable {

  /**
   * Closes this stream and releases any system resources associated with it.
   * @throws IOException if an I/O error occurs
   */
  public void close();
}
