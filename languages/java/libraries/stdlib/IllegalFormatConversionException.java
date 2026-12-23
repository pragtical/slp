import java.util.IllegalFormatConversionException;

/**
 * Unchecked exception thrown when the argument corresponding to the format specifier is of an incompatible type.
 */
public class IllegalFormatConversionException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the mismatched conversion and the corresponding argument class.
   * @param c Inapplicable conversion
   * @param arg Class of the mismatched argument
   */
  public IllegalFormatConversionException(char c, Class<?> arg);

  /**
   * Returns the inapplicable conversion.
   * @return The inapplicable conversion
   */
  public char getConversion();

  /**
   * Returns the class of the mismatched argument.
   * @return The class of the mismatched argument
   */
  public Class<?> getArgumentClass();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
