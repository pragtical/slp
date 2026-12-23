import java.nio.channels.spi.AbstractInterruptibleChannel;

/**
 * Base implementation class for interruptible channels.
 */
public class AbstractInterruptibleChannel extends Channel, InterruptibleChannel {

  /**
   * Closes this channel.
   * @throws IOException If an I/O error occurs
   */
  public void close();

  /**
   * Tells whether or not this channel is open.
   * @return `true` if, and only if, this channel is open
   */
  public boolean isOpen();
}
