import java.util.concurrent.Callable;

/**
 * A task that returns a result and may throw an exception.
 */
public interface Callable {

  /**
   * Computes a result, or throws an exception if unable to do so.
   * @return computed result
   * @throws Exception if unable to compute a result
   */
  public V call();
}
