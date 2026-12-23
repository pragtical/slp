import java.util.NoSuchElementException;

/**
 * Thrown by various accessor methods to indicate that the element being requested does not exist.
 */
public class NoSuchElementException extends RuntimeException {

  /**
   * Constructs a `NoSuchElementException` with `null` as its error message string.
   */
  public NoSuchElementException();

  /**
   * Constructs a `NoSuchElementException` with the specified detail message and cause.
   * @param s the detail message, or null
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method), or null
   */
  public NoSuchElementException(String s, Throwable cause);

  /**
   * Constructs a `NoSuchElementException` with the specified cause.
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method)
   */
  public NoSuchElementException(Throwable cause);

  /**
   * Constructs a `NoSuchElementException`, saving a reference to the error message string `s` for later retrieval by the `getMessage` method.
   * @param s the detail message.
   */
  public NoSuchElementException(String s);
}
