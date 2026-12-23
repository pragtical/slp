import java.net.PortUnreachableException;

/**
 * Signals that an ICMP Port Unreachable message has been received on a connected datagram.
 */
public class PortUnreachableException extends SocketException {

  /**
   * Constructs a new `PortUnreachableException` with a detail message.
   * @param msg the detail message
   */
  public PortUnreachableException(String msg);

  /**
   * Construct a new `PortUnreachableException` with no detailed message.
   */
  public PortUnreachableException();
}
