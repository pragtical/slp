import javax.security.auth.callback.UnsupportedCallbackException;

/**
 * Signals that a `CallbackHandler` does not recognize a particular `Callback`.
 */
public class UnsupportedCallbackException extends Exception {

  /**
   * Constructs an `UnsupportedCallbackException` with no detail message.
   * @param callback the unrecognized `Callback`.
   */
  public UnsupportedCallbackException(Callback callback);

  /**
   * Constructs a UnsupportedCallbackException with the specified detail message.
   * @param callback the unrecognized `Callback`.
   * @param msg the detail message.
   */
  public UnsupportedCallbackException(Callback callback, String msg);

  /**
   * Get the unrecognized `Callback`.
   * @return the unrecognized `Callback`.
   */
  public Callback getCallback();
}
