import java.util.MissingFormatWidthException;

/**
 * Unchecked exception thrown when the format width is required.
 */
public class MissingFormatWidthException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the specified format specifier.
   * @param s The format specifier which does not have a width
   */
  public MissingFormatWidthException(String s);

  /**
   * Returns the format specifier which does not have a width.
   * @return The format specifier which does not have a width
   */
  public String getFormatSpecifier();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
