import java.nio.channels.spi.SelectorProvider;

/**
 * Service-provider class for selectors and selectable channels.
 */
public class SelectorProvider {

  /**
   * Returns the system-wide default selector provider for this invocation of the Java virtual machine.
   * @return The system-wide default selector provider
   */
  public static SelectorProvider provider();

  /**
   * Opens a datagram channel.
   * @return The new channel
   * @throws IOException If an I/O error occurs
   */
  public DatagramChannel openDatagramChannel();

  /**
   * Opens a datagram channel.
   * @param family The protocol family
   * @return A new datagram channel
   * @throws UnsupportedOperationException If the specified protocol family is not supported
   * @throws IOException If an I/O error occurs
   */
  public DatagramChannel openDatagramChannel(ProtocolFamily family);

  /**
   * Opens a pipe.
   * @return The new pipe
   * @throws IOException If an I/O error occurs
   */
  public Pipe openPipe();

  /**
   * Opens a selector.
   * @return The new selector
   * @throws IOException If an I/O error occurs
   */
  public AbstractSelector openSelector();

  /**
   * Opens a server-socket channel.
   * @return The new channel
   * @throws IOException If an I/O error occurs
   */
  public ServerSocketChannel openServerSocketChannel();

  /**
   * Opens a socket channel.
   * @return The new channel
   * @throws IOException If an I/O error occurs
   */
  public SocketChannel openSocketChannel();

  /**
   * Returns the channel inherited from the entity that created this Java virtual machine.
   * @return The inherited channel, if any, otherwise `null`.
   * @throws IOException If an I/O error occurs
   */
  public Channel inheritedChannel();

  /**
   * Opens a socket channel.
   * @param family The protocol family
   * @return The new channel
   * @throws UnsupportedOperationException If the specified protocol family is not supported
   * @throws IOException If an I/O error occurs
   */
  public SocketChannel openSocketChannel(ProtocolFamily family);

  /**
   * Opens a server-socket channel.
   * @param family The protocol family
   * @return The new channel
   * @throws UnsupportedOperationException If the specified protocol family is not supported
   * @throws IOException If an I/O error occurs
   */
  public ServerSocketChannel openServerSocketChannel(ProtocolFamily family);
}
