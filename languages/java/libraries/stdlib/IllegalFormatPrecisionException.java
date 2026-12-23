import java.util.IllegalFormatPrecisionException;

/**
 * Unchecked exception thrown when the precision is a negative value other than `-1`, the conversion does not support a precision, or the value is otherwise unsupported.
 */
public class IllegalFormatPrecisionException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the specified precision.
   * @param p The precision
   */
  public IllegalFormatPrecisionException(int p);

  /**
   * Returns the precision.
   * @return The precision
   */
  public int getPrecision();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
