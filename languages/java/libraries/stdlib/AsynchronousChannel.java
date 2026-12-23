import java.nio.channels.AsynchronousChannel;

/**
 * A channel that supports asynchronous I/O operations.
 */
public interface AsynchronousChannel extends Channel {

  /**
   * Closes this channel.
   * @throws IOException If an I/O error occurs
   */
  public void close();
}
