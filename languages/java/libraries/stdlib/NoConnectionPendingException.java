import java.nio.channels.NoConnectionPendingException;

/**
 * Unchecked exception thrown when the `finishConnect` method of a `SocketChannel` is invoked without first successfully invoking its `connect` method.
 */
public class NoConnectionPendingException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public NoConnectionPendingException();
}
