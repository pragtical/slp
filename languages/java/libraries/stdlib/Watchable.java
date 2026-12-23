import java.nio.file.Watchable;

/**
 * An object that may be registered with a watch service so that it can be watched for changes and events.
 */
public interface Watchable {

  /**
   * Registers an object with a watch service.
   * @param watcher the watch service to which this object is to be registered
   * @param events the events for which this object should be registered
   * @param modifiers the modifiers, if any, that modify how the object is registered
   * @return a key representing the registration of this object with the given watch service
   * @throws UnsupportedOperationException if unsupported events or modifiers are specified
   * @throws IllegalArgumentException if an invalid of combination of events are modifiers are specified
   * @throws ClosedWatchServiceException if the watch service is closed
   * @throws IOException if an I/O error occurs
   */
  public WatchKey register(WatchService watcher, WatchEvent.Kind<?>[] events, WatchEvent.Modifier... modifiers);

  /**
   * Registers an object with a watch service.
   * @param watcher the watch service to which this object is to be registered
   * @param events the events for which this object should be registered
   * @return a key representing the registration of this object with the given watch service
   * @throws UnsupportedOperationException if unsupported events are specified
   * @throws IllegalArgumentException if an invalid of combination of events are specified
   * @throws ClosedWatchServiceException if the watch service is closed
   * @throws IOException if an I/O error occurs
   */
  public WatchKey register(WatchService watcher, WatchEvent.Kind<?>... events);
}
