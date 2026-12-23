import java.io.Flushable;

/**
 * A `Flushable` is a destination of data that can be flushed.
 */
public interface Flushable {

  /**
   * Flushes this stream by writing any buffered output to the underlying stream.
   * @throws IOException If an I/O error occurs
   */
  public void flush();
}
