import java.util.concurrent.locks.ReadWriteLock;

/**
 * A `ReadWriteLock` maintains a pair of associated `locks`, one for read-only operations and one for writing.
 */
public interface ReadWriteLock {

  /**
   * Returns the lock used for reading.
   * @return the lock used for reading
   */
  public Lock readLock();

  /**
   * Returns the lock used for writing.
   * @return the lock used for writing
   */
  public Lock writeLock();
}
