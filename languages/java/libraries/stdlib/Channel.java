import java.nio.channels.Channel;

/**
 * A nexus for I/O operations.
 */
public interface Channel extends Closeable {

  /**
   * Tells whether or not this channel is open.
   * @return `true` if, and only if, this channel is open
   */
  public boolean isOpen();

  /**
   * Closes this channel.
   * @throws IOException If an I/O error occurs
   */
  public void close();
}
