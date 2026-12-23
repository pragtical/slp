import java.util.UnknownFormatFlagsException;

/**
 * Unchecked exception thrown when an unknown flag is given.
 */
public class UnknownFormatFlagsException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the specified flags.
   * @param f The set of format flags which contain an unknown flag
   */
  public UnknownFormatFlagsException(String f);

  /**
   * Returns the set of flags which contains an unknown flag.
   * @return The flags
   */
  public String getFlags();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
