import java.nio.file.WatchKey;

/**
 * A token representing the registration of a `watchable` object with a `WatchService`.
 */
public interface WatchKey {

  /**
   * Tells whether or not this watch key is valid.
   * @return `true` if, and only if, this watch key is valid
   */
  public boolean isValid();

  /**
   * Retrieves and removes all pending events for this watch key, returning a `List` of the events that were retrieved.
   * @return the list of the events retrieved; may be empty
   */
  public List<WatchEvent<?>> pollEvents();

  /**
   * Resets this watch key.
   * @return `true` if the watch key is valid and has been reset, and `false` if the watch key could not be reset because it is no longer `valid`
   */
  public boolean reset();

  /**
   * Cancels the registration with the watch service.
   */
  public void cancel();

  /**
   * Returns the object for which this watch key was created.
   * @return the object for which this watch key was created
   */
  public Watchable watchable();
}
