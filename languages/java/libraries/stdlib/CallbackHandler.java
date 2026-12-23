import javax.security.auth.callback.CallbackHandler;

/**
 * An application implements a `CallbackHandler` and passes it to underlying security services so that they may interact with the application to retrieve specific authentication data, such as usernames and passwords, or to display certain information, such as error and warning messages.
 */
public interface CallbackHandler {

  /**
   * Retrieve or display the information requested in the provided Callbacks.
   * @param callbacks an array of `Callback` objects provided by an underlying security service which contains the information requested to be retrieved or displayed.
   * @throws java.io.IOException if an input or output error occurs.
   * @throws UnsupportedCallbackException if the implementation of this method does not support one or more of the Callbacks specified in the `callbacks` parameter.
   */
  public void handle(Callback[] callbacks);
}
