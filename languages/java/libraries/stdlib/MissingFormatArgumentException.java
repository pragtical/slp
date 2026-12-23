import java.util.MissingFormatArgumentException;

/**
 * Unchecked exception thrown when there is a format specifier which does not have a corresponding argument or if an argument index refers to an argument that does not exist.
 */
public class MissingFormatArgumentException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the unmatched format specifier.
   * @param s Format specifier which does not have a corresponding argument
   */
  public MissingFormatArgumentException(String s);

  /**
   * Returns the unmatched format specifier.
   * @return The unmatched format specifier
   */
  public String getFormatSpecifier();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
