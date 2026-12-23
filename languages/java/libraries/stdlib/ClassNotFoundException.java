/**
 * Thrown when an application tries to load in a class through its string name using: The `forName` method in class `Class`.
 */
public class ClassNotFoundException extends ReflectiveOperationException {

  /**
   * Constructs a `ClassNotFoundException` with no detail message.
   */
  public ClassNotFoundException();

  /**
   * Constructs a `ClassNotFoundException` with the specified detail message.
   * @param s the detail message.
   */
  public ClassNotFoundException(String s);

  /**
   * Constructs a `ClassNotFoundException` with the specified detail message and optional exception that was raised while loading the class.
   * @param s the detail message
   * @param ex the exception that was raised while loading the class
   */
  public ClassNotFoundException(String s, Throwable ex);

  /**
   * Returns the exception that was raised if an error occurred while attempting to load the class.
   * @return the `Exception` that was raised while loading a class
   */
  public Throwable getException();
}
