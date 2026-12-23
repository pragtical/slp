import java.lang.reflect.InvocationTargetException;

/**
 * InvocationTargetException is a checked exception that wraps an exception thrown by an invoked method or constructor.
 */
public class InvocationTargetException extends ReflectiveOperationException {

  /**
   * Constructs a InvocationTargetException with a target exception.
   * @param target the target exception, may be `null`
   */
  public InvocationTargetException(Throwable target);

  /**
   * Constructs a InvocationTargetException with a target exception and a detail message.
   * @param target the target exception, may be `null`
   * @param s the detail message, may be `null`
   */
  public InvocationTargetException(Throwable target, String s);

  /**
   * Get the thrown target exception.
   * @return the thrown target exception (cause of this exception).
   */
  public Throwable getTargetException();

  /**
   * Returns the cause of this exception (the thrown target exception, which may be `null`).
   * @return the cause of this exception.
   */
  public Throwable getCause();
}
