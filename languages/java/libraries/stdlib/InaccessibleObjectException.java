import java.lang.reflect.InaccessibleObjectException;

/**
 * Thrown when Java language access checks cannot be suppressed.
 */
public class InaccessibleObjectException extends RuntimeException {

  /**
   * Constructs an `InaccessibleObjectException` with no detail message.
   */
  public InaccessibleObjectException();

  /**
   * Constructs an `InaccessibleObjectException` with the given detail message.
   * @param msg The detail message, may be `null`
   */
  public InaccessibleObjectException(String msg);
}
