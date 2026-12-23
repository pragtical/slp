import java.util.IllegalFormatWidthException;

/**
 * Unchecked exception thrown when the format width is a negative value other than `-1` or is otherwise unsupported.
 */
public class IllegalFormatWidthException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the specified width.
   * @param w The width
   */
  public IllegalFormatWidthException(int w);

  /**
   * Returns the width.
   * @return The width
   */
  public int getWidth();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
