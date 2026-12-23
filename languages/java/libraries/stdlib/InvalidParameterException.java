import java.security.InvalidParameterException;

/**
 * This exception, designed for use by the JCA/JCE engine classes, is thrown when an invalid parameter is passed to a method.
 */
public class InvalidParameterException extends IllegalArgumentException {

  /**
   * Constructs an `InvalidParameterException` with no detail message.
   */
  public InvalidParameterException();

  /**
   * Constructs an `InvalidParameterException` with the specified detail message.
   * @param msg the detail message.
   */
  public InvalidParameterException(String msg);

  /**
   * Constructs an `InvalidParameterException` with the specified detail message and cause.
   * @param msg the detail message (which is saved for later retrieval by the `Throwable#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public InvalidParameterException(String msg, Throwable cause);

  /**
   * Constructs an `InvalidParameterException` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `Throwable#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public InvalidParameterException(Throwable cause);
}
