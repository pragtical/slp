import java.lang.reflect.MalformedParametersException;

/**
 * Thrown when `the java.lang.reflect package` attempts to read method parameters from a class file and determines that one or more parameters are malformed.
 */
public class MalformedParametersException extends RuntimeException {

  /**
   * Create a `MalformedParametersException` with an empty reason.
   */
  public MalformedParametersException();

  /**
   * Create a `MalformedParametersException`.
   * @param reason The reason for the exception, may be `null`
   */
  public MalformedParametersException(String reason);
}
