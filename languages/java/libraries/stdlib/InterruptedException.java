/**
 * Thrown when a thread executing a blocking method is `interrupted`.
 */
public class InterruptedException extends Exception {

  /**
   * Constructs an `InterruptedException` with no detail message.
   */
  public InterruptedException();

  /**
   * Constructs an `InterruptedException` with the specified detail message.
   * @param s the detail message.
   */
  public InterruptedException(String s);
}
