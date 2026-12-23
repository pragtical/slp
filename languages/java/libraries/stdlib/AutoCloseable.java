/**
 * An object that may hold resources (such as file or socket handles) until it is closed.
 */
public interface AutoCloseable {

  /**
   * Closes this resource, relinquishing any underlying resources.
   * @throws Exception if this resource cannot be closed
   */
  public void close();
}
