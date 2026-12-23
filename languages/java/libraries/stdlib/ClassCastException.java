/**
 * Thrown to indicate that the code has attempted to cast an object to a subclass of which it is not an instance.
 */
public class ClassCastException extends RuntimeException {

  /**
   * Constructs a `ClassCastException` with no detail message.
   */
  public ClassCastException();

  /**
   * Constructs a `ClassCastException` with the specified detail message.
   * @param s the detail message.
   */
  public ClassCastException(String s);
}
