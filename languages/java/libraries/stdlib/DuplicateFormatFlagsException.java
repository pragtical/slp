import java.util.DuplicateFormatFlagsException;

/**
 * Unchecked exception thrown when duplicate flags are provided in the format specifier.
 */
public class DuplicateFormatFlagsException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the specified flags.
   * @param f The set of format flags which contain a duplicate flag.
   */
  public DuplicateFormatFlagsException(String f);

  /**
   * Returns the set of flags which contains a duplicate flag.
   * @return The flags
   */
  public String getFlags();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
