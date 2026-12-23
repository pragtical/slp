/**
 * Thrown if an application tries to create an array with negative size.
 */
public class NegativeArraySizeException extends RuntimeException {

  /**
   * Constructs a `NegativeArraySizeException` with no detail message.
   */
  public NegativeArraySizeException();

  /**
   * Constructs a `NegativeArraySizeException` with the specified detail message.
   * @param s the detail message.
   */
  public NegativeArraySizeException(String s);
}
