/**
 * Thrown when a particular method cannot be found.
 */
public class NoSuchMethodException extends ReflectiveOperationException {

  /**
   * Constructs a `NoSuchMethodException` without a detail message.
   */
  public NoSuchMethodException();

  /**
   * Constructs a `NoSuchMethodException` with a detail message.
   * @param s the detail message.
   */
  public NoSuchMethodException(String s);
}
