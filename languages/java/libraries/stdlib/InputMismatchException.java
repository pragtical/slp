import java.util.InputMismatchException;

/**
 * Thrown by a `Scanner` to indicate that the token retrieved does not match the pattern for the expected type, or that the token is out of range for the expected type.
 */
public class InputMismatchException extends NoSuchElementException {

  /**
   * Constructs an `InputMismatchException` with `null` as its error message string.
   */
  public InputMismatchException();

  /**
   * Constructs an `InputMismatchException`, saving a reference to the error message string `s` for later retrieval by the `getMessage` method.
   * @param s the detail message.
   */
  public InputMismatchException(String s);
}
