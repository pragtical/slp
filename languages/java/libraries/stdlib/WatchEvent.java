import java.nio.file.WatchEvent;

/**
 * An event or a repeated event for an object that is registered with a `WatchService`.
 */
public interface WatchEvent {

  /**
   * Returns the event kind.
   * @return the event kind
   */
  public Kind<T> kind();

  /**
   * Returns the event count.
   * @return the event count
   */
  public int count();

  /**
   * Returns the context for the event.
   * @return the event context; may be `null`
   */
  public T context();
}
