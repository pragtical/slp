/**
 * Signals that the class doesn't have a field of a specified name.
 */
public class NoSuchFieldException extends ReflectiveOperationException {

  /**
   * Constructor.
   */
  public NoSuchFieldException();

  /**
   * Constructor with a detail message.
   * @param s the detail message
   */
  public NoSuchFieldException(String s);
}
