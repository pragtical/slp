import java.nio.file.WatchService;

/**
 * A watch service that watches registered objects for changes and events.
 */
public interface WatchService extends Closeable {

  /**
   * Closes this watch service.
   * @throws IOException if an I/O error occurs
   */
  public void close();

  /**
   * Retrieves and removes the next watch key, or `null` if none are present.
   * @return the next watch key, or `null`
   * @throws ClosedWatchServiceException if this watch service is closed
   */
  public WatchKey poll();

  /**
   * Retrieves and removes the next watch key, waiting if necessary up to the specified wait time if none are yet present.
   * @param timeout how long to wait before giving up, in units of unit
   * @param unit a `TimeUnit` determining how to interpret the timeout parameter
   * @return the next watch key, or `null`
   * @throws ClosedWatchServiceException if this watch service is closed, or it is closed while waiting for the next key
   * @throws InterruptedException if interrupted while waiting
   */
  public WatchKey poll(long timeout, TimeUnit unit);

  /**
   * Retrieves and removes next watch key, waiting if none are yet present.
   * @return the next watch key
   * @throws ClosedWatchServiceException if this watch service is closed, or it is closed while waiting for the next key
   * @throws InterruptedException if interrupted while waiting
   */
  public WatchKey take();
}
