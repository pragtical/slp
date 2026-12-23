import java.net.SocketOption;

/**
 * A socket option associated with a socket.
 */
public interface SocketOption {

  /**
   * Returns the name of the socket option.
   * @return the name of the socket option
   */
  public String name();

  /**
   * Returns the type of the socket option value.
   * @return the type of the socket option value
   */
  public Class<T> type();
}
