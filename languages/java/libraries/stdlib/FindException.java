import java.lang.module.FindException;

/**
 * Thrown by a `ModuleFinder` when an error occurs finding a module.
 */
public class FindException extends RuntimeException {

  /**
   * Constructs a `FindException` with no detail message.
   */
  public FindException();

  /**
   * Constructs a `FindException` with the given detail message.
   * @param msg The detail message; can be `null`
   */
  public FindException(String msg);

  /**
   * Constructs a `FindException` with the given cause.
   * @param cause The cause; can be `null`
   */
  public FindException(Throwable cause);

  /**
   * Constructs a `FindException` with the given detail message and cause.
   * @param msg The detail message; can be `null`
   * @param cause The cause; can be `null`
   */
  public FindException(String msg, Throwable cause);
}
