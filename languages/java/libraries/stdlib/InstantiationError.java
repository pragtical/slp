/**
 * Thrown when an application tries to use the Java `new` construct to instantiate an abstract class or an interface.
 */
public class InstantiationError extends IncompatibleClassChangeError {

  /**
   * Constructs an `InstantiationError` with no detail message.
   */
  public InstantiationError();

  /**
   * Constructs an `InstantiationError` with the specified detail message.
   * @param s the detail message.
   */
  public InstantiationError(String s);
}
