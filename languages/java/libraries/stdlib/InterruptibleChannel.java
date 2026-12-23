import java.nio.channels.InterruptibleChannel;

/**
 * A channel that can be asynchronously closed and interrupted.
 */
public interface InterruptibleChannel extends Channel {

  /**
   * Closes this channel.
   * @throws IOException If an I/O error occurs
   */
  public void close();
}
