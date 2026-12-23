import java.lang.invoke.WrongMethodTypeException;

/**
 * Thrown to indicate that code has attempted to call a method handle via the wrong method type.
 */
public class WrongMethodTypeException extends RuntimeException {

  /**
   * Constructs a `WrongMethodTypeException` with no detail message.
   */
  public WrongMethodTypeException();

  /**
   * Constructs a `WrongMethodTypeException` with the specified detail message.
   * @param s the detail message.
   */
  public WrongMethodTypeException(String s);
}
