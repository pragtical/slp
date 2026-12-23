import java.net.SocketImpl;

/**
 * The abstract class `SocketImpl` is a common superclass of all classes that actually implement sockets.
 */
public class SocketImpl extends SocketOptions {

  /**
   * Returns the address and port of this socket as a `String`.
   * @return a string representation of this socket.
   */
  public String toString();
}
