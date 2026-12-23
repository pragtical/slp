import java.security.spec.InvalidParameterSpecException;

/**
 * This is the exception for invalid parameter specifications.
 */
public class InvalidParameterSpecException extends GeneralSecurityException {

  /**
   * Constructs an InvalidParameterSpecException with no detail message.
   */
  public InvalidParameterSpecException();

  /**
   * Constructs an InvalidParameterSpecException with the specified detail message.
   * @param msg the detail message.
   */
  public InvalidParameterSpecException(String msg);
}
