import java.lang.ref.ReferenceQueue;

/**
 * Reference queues, to which registered reference objects are appended by the garbage collector after the appropriate reachability changes are detected.
 */
public class ReferenceQueue {

  /**
   * Constructs a new reference-object queue.
   */
  public ReferenceQueue();

  /**
   * Polls this queue to see if a reference object is available.
   * @return A reference object, if one was immediately available, otherwise `null`
   */
  public Reference<? extends T> poll();

  /**
   * Removes the next reference object in this queue, blocking until either one becomes available or the given timeout period expires.
   * @param timeout If positive, block for up to `timeout` milliseconds while waiting for a reference to be added to this queue. If zero, block indefinitely.
   * @return A reference object, if one was available within the specified timeout period, otherwise `null`
   * @throws IllegalArgumentException If the value of the timeout argument is negative
   * @throws InterruptedException If the timeout wait is interrupted
   */
  public Reference<? extends T> remove(long timeout);

  /**
   * Removes the next reference object in this queue, blocking until one becomes available.
   * @return A reference object, blocking until one becomes available
   * @throws InterruptedException If the wait is interrupted
   */
  public Reference<? extends T> remove();
}
