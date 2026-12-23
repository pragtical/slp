import java.util.IllegalFormatFlagsException;

/**
 * Unchecked exception thrown when an illegal combination flags is given.
 */
public class IllegalFormatFlagsException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the specified flags.
   * @param f The set of format flags which contain an illegal combination
   */
  public IllegalFormatFlagsException(String f);

  /**
   * Returns the set of flags which contains an illegal combination.
   * @return The flags
   */
  public String getFlags();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
