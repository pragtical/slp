/**
 * Thrown to indicate that a thread has attempted to wait on an object's monitor or to notify other threads waiting on an object's monitor without owning the specified monitor.
 */
public class IllegalMonitorStateException extends RuntimeException {

  /**
   * Constructs an `IllegalMonitorStateException` with no detail message.
   */
  public IllegalMonitorStateException();

  /**
   * Constructs an `IllegalMonitorStateException` with the specified detail message.
   * @param s the detail message.
   */
  public IllegalMonitorStateException(String s);
}
