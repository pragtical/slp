/**
 * Thrown if the Java Virtual Machine or a `ClassLoader` instance tries to load in the definition of a class (as part of a normal method call or as part of creating a new instance using the `new` expression) and no definition of the class could be found.
 */
public class NoClassDefFoundError extends LinkageError {

  /**
   * Constructs a `NoClassDefFoundError` with no detail message.
   */
  public NoClassDefFoundError();

  /**
   * Constructs a `NoClassDefFoundError` with the specified detail message.
   * @param s the detail message.
   */
  public NoClassDefFoundError(String s);
}
