/**
 * Thrown to indicate that an assertion has failed.
 */
public class AssertionError extends Error {

  /**
   * Constructs an AssertionError with no detail message.
   */
  public AssertionError();

  /**
   * Constructs an AssertionError with its detail message derived from the specified object, which is converted to a string as defined in section 5.1.11 of The Java Language Specification.
   * @param detailMessage value to be used in constructing detail message
   */
  public AssertionError(Object detailMessage);

  /**
   * Constructs an AssertionError with its detail message derived from the specified `boolean`, which is converted to a string as defined in section 5.1.11 of The Java Language Specification.
   * @param detailMessage value to be used in constructing detail message
   */
  public AssertionError(boolean detailMessage);

  /**
   * Constructs an AssertionError with its detail message derived from the specified `char`, which is converted to a string as defined in section 5.1.11 of The Java Language Specification.
   * @param detailMessage value to be used in constructing detail message
   */
  public AssertionError(char detailMessage);

  /**
   * Constructs an AssertionError with its detail message derived from the specified `int`, which is converted to a string as defined in section 5.1.11 of The Java Language Specification.
   * @param detailMessage value to be used in constructing detail message
   */
  public AssertionError(int detailMessage);

  /**
   * Constructs an AssertionError with its detail message derived from the specified `long`, which is converted to a string as defined in section 5.1.11 of The Java Language Specification.
   * @param detailMessage value to be used in constructing detail message
   */
  public AssertionError(long detailMessage);

  /**
   * Constructs an AssertionError with its detail message derived from the specified `float`, which is converted to a string as defined in section 5.1.11 of The Java Language Specification.
   * @param detailMessage value to be used in constructing detail message
   */
  public AssertionError(float detailMessage);

  /**
   * Constructs an AssertionError with its detail message derived from the specified `double`, which is converted to a string as defined in section 5.1.11 of The Java Language Specification.
   * @param detailMessage value to be used in constructing detail message
   */
  public AssertionError(double detailMessage);

  /**
   * Constructs a new `AssertionError` with the specified detail message and cause.
   * @param message the detail message, may be `null`
   * @param cause the cause, may be `null`
   */
  public AssertionError(String message, Throwable cause);
}
