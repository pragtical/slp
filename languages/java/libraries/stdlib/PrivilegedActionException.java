import java.security.PrivilegedActionException;

/**
 * This exception is thrown by `doPrivileged(PrivilegedExceptionAction)` and `doPrivileged(PrivilegedExceptionAction, AccessControlContext context)` to indicate that the action being performed threw a checked exception.
 */
public class PrivilegedActionException extends Exception {

  /**
   * Constructs a new `PrivilegedActionException` &quot;wrapping&quot; the specific Exception.
   * @param exception The exception thrown
   */
  public PrivilegedActionException(Exception exception);

  /**
   * Returns the exception thrown by the computation that resulted in this `PrivilegedActionException`.
   * @return the exception thrown by the computation that resulted in this `PrivilegedActionException`.
   */
  public Exception getException();

  /**
   * Returns a short description of this throwable.
   * @return a string representation of this throwable.
   */
  public String toString();
}
