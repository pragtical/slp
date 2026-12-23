import java.util.EventListenerProxy;

/**
 * An abstract wrapper class for an `EventListener` class which associates a set of additional parameters with the listener.
 */
public class EventListenerProxy extends EventListener {

  /**
   * Returns the listener associated with the proxy.
   * @return the listener associated with the proxy
   */
  public T getListener();
}
