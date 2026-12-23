import java.util.concurrent.Delayed;

/**
 * A mix-in style interface for marking objects that should be acted upon after a given delay.
 */
public interface Delayed extends Comparable {

  /**
   * Returns the remaining delay associated with this object, in the given time unit.
   * @param unit the time unit
   * @return the remaining delay; zero or negative values indicate that the delay has already elapsed
   */
  public long getDelay(TimeUnit unit);
}
