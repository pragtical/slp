import javax.security.auth.callback.TextOutputCallback;

/**
 * Underlying security services instantiate and pass a `TextOutputCallback` to the `handle` method of a `CallbackHandler` to display information messages, warning messages and error messages.
 */
public class TextOutputCallback extends Callback, Serializable {

  /**
   * Information message.
   */
  public static final int INFORMATION;

  /**
   * Warning message.
   */
  public static final int WARNING;

  /**
   * Error message.
   */
  public static final int ERROR;

  /**
   * Construct a TextOutputCallback with a message type and message to be displayed.
   * @param messageType the message type (`INFORMATION`, `WARNING` or `ERROR`).
   * @param message the message to be displayed.
   * @throws IllegalArgumentException if `messageType` is not either `INFORMATION`, `WARNING` or `ERROR`, if `message` is null, or if `message` has a length of 0.
   */
  public TextOutputCallback(int messageType, String message);

  /**
   * Get the message type.
   * @return the message type (`INFORMATION`, `WARNING` or `ERROR`).
   */
  public int getMessageType();

  /**
   * Get the message to be displayed.
   * @return the message to be displayed.
   */
  public String getMessage();
}
