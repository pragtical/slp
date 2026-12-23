import javax.net.ssl.HandshakeCompletedListener;

/**
 * This interface is implemented by any class which wants to receive notifications about the completion of an SSL protocol handshake on a given SSL connection.
 */
public interface HandshakeCompletedListener extends EventListener {

  /**
   * This method is invoked on registered objects when a SSL handshake is completed.
   * @param event the event identifying when the SSL Handshake completed on a given SSL connection
   */
  public void handshakeCompleted(HandshakeCompletedEvent event);
}
