import java.util.FormatFlagsConversionMismatchException;

/**
 * Unchecked exception thrown when a conversion and flag are incompatible.
 */
public class FormatFlagsConversionMismatchException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the specified flag and conversion.
   * @param f The flag
   * @param c The conversion
   */
  public FormatFlagsConversionMismatchException(String f, char c);

  /**
   * Returns the incompatible flag.
   * @return The flag
   */
  public String getFlags();

  /**
   * Returns the incompatible conversion.
   * @return The conversion
   */
  public char getConversion();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
