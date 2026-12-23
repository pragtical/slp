import java.util.concurrent.TransferQueue;

/**
 * A `BlockingQueue` in which producers may wait for consumers to receive elements.
 */
public interface TransferQueue extends BlockingQueue {

  /**
   * Transfers the element to a waiting consumer immediately, if possible.
   * @param e the element to transfer
   * @return `true` if the element was transferred, else `false`
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this queue
   */
  public boolean tryTransfer(E e);

  /**
   * Transfers the element to a consumer, waiting if necessary to do so.
   * @param e the element to transfer
   * @throws InterruptedException if interrupted while waiting, in which case the element is not left enqueued
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this queue
   */
  public void transfer(E e);

  /**
   * Transfers the element to a consumer if it is possible to do so before the timeout elapses.
   * @param e the element to transfer
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return `true` if successful, or `false` if the specified waiting time elapses before completion, in which case the element is not left enqueued
   * @throws InterruptedException if interrupted while waiting, in which case the element is not left enqueued
   * @throws ClassCastException if the class of the specified element prevents it from being added to this queue
   * @throws NullPointerException if the specified element is null
   * @throws IllegalArgumentException if some property of the specified element prevents it from being added to this queue
   */
  public boolean tryTransfer(E e, long timeout, TimeUnit unit);

  /**
   * Returns `true` if there is at least one consumer waiting to receive an element via `#take` or timed `poll`.
   * @return `true` if there is at least one waiting consumer
   */
  public boolean hasWaitingConsumer();

  /**
   * Returns an estimate of the number of consumers waiting to receive elements via `#take` or timed `poll`.
   * @return the number of consumers waiting to receive elements
   */
  public int getWaitingConsumerCount();
}
