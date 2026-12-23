import java.util.UnknownFormatConversionException;

/**
 * Unchecked exception thrown when an unknown conversion is given.
 */
public class UnknownFormatConversionException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the unknown conversion.
   * @param s Unknown conversion
   */
  public UnknownFormatConversionException(String s);

  /**
   * Returns the unknown conversion.
   * @return The unknown conversion.
   */
  public String getConversion();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
