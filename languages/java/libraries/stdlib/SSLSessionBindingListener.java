import javax.net.ssl.SSLSessionBindingListener;

/**
 * This interface is implemented by objects which want to know when they are being bound or unbound from a SSLSession.
 */
public interface SSLSessionBindingListener extends EventListener {

  /**
   * This is called to notify the listener that it is being bound into an SSLSession.
   * @param event the event identifying the SSLSession into which the listener is being bound.
   */
  public void valueBound(SSLSessionBindingEvent event);

  /**
   * This is called to notify the listener that it is being unbound from a SSLSession.
   * @param event the event identifying the SSLSession from which the listener is being unbound.
   */
  public void valueUnbound(SSLSessionBindingEvent event);
}
