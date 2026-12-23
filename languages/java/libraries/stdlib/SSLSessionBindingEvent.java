import javax.net.ssl.SSLSessionBindingEvent;

/**
 * This event is propagated to a SSLSessionBindingListener.
 */
public class SSLSessionBindingEvent extends EventObject {

  /**
   * Constructs a new SSLSessionBindingEvent.
   * @param session the SSLSession acting as the source of the event
   * @param name the name to which the object is being bound or unbound
   * @throws IllegalArgumentException if `session` is null.
   */
  public SSLSessionBindingEvent(SSLSession session, String name);

  /**
   * Returns the name to which the object is being bound, or the name from which the object is being unbound.
   * @return the name to which the object is being bound or unbound
   */
  public String getName();

  /**
   * Returns the SSLSession into which the listener is being bound or from which the listener is being unbound.
   * @return the `SSLSession`
   */
  public SSLSession getSession();
}
