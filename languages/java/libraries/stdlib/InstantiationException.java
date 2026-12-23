/**
 * Thrown when an application tries to create an instance of a class using the `newInstance` method in class `Class`, but the specified class object cannot be instantiated.
 */
public class InstantiationException extends ReflectiveOperationException {

  /**
   * Constructs an `InstantiationException` with no detail message.
   */
  public InstantiationException();

  /**
   * Constructs an `InstantiationException` with the specified detail message.
   * @param s the detail message.
   */
  public InstantiationException(String s);
}
