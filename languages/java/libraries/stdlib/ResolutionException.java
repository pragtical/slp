import java.lang.module.ResolutionException;

/**
 * Thrown when resolving a set of modules, or resolving a set of modules with service binding, fails.
 */
public class ResolutionException extends RuntimeException {

  /**
   * Constructs a `ResolutionException` with no detail message.
   */
  public ResolutionException();

  /**
   * Constructs a `ResolutionException` with the given detail message.
   * @param msg The detail message; can be `null`
   */
  public ResolutionException(String msg);

  /**
   * Constructs an instance of this exception with the given cause.
   * @param cause The cause; can be `null`
   */
  public ResolutionException(Throwable cause);

  /**
   * Constructs a `ResolutionException` with the given detail message and cause.
   * @param msg The detail message; can be `null`
   * @param cause The cause; can be `null`
   */
  public ResolutionException(String msg, Throwable cause);
}
