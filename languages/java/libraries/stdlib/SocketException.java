import java.net.SocketException;

/**
 * Thrown to indicate that there is an error creating or accessing a Socket.
 */
public class SocketException extends IOException {

  /**
   * Constructs a new `SocketException` with the specified detail message.
   * @param msg the detail message.
   */
  public SocketException(String msg);

  /**
   * Constructs a new `SocketException` with no detail message.
   */
  public SocketException();

  /**
   * Constructs a new `SocketException` with the specified detail message and cause.
   * @param msg the detail message.
   * @param cause the cause
   */
  public SocketException(String msg, Throwable cause);

  /**
   * Constructs a new `SocketException` with the specified cause.
   * @param cause the cause
   */
  public SocketException(Throwable cause);
}
