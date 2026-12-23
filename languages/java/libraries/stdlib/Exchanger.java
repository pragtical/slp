import java.util.concurrent.Exchanger;

/**
 * A synchronization point at which threads can pair and swap elements within pairs.
 */
public class Exchanger {

  /**
   * Creates a new Exchanger.
   */
  public Exchanger();

  /**
   * Waits for another thread to arrive at this exchange point (unless the current thread is `interrupted`), and then transfers the given object to it, receiving its object in return.
   * @param x the object to exchange
   * @return the object provided by the other thread
   * @throws InterruptedException if the current thread was interrupted while waiting
   */
  public V exchange(V x);

  /**
   * Waits for another thread to arrive at this exchange point (unless the current thread is `interrupted` or the specified waiting time elapses), and then transfers the given object to it, receiving its object in return.
   * @param x the object to exchange
   * @param timeout the maximum time to wait
   * @param unit the time unit of the `timeout` argument
   * @return the object provided by the other thread
   * @throws InterruptedException if the current thread was interrupted while waiting
   * @throws TimeoutException if the specified waiting time elapses before another thread enters the exchange
   */
  public V exchange(V x, long timeout, TimeUnit unit);
}
