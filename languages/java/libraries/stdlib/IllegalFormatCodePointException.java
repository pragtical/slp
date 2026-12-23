import java.util.IllegalFormatCodePointException;

/**
 * Unchecked exception thrown when a character with an invalid Unicode code point as defined by `Character#isValidCodePoint` is passed to the `Formatter`.
 */
public class IllegalFormatCodePointException extends IllegalFormatException {

  /**
   * Constructs an instance of this class with the specified illegal code point as defined by `Character#isValidCodePoint`.
   * @param c The illegal Unicode code point
   */
  public IllegalFormatCodePointException(int c);

  /**
   * Returns the illegal code point as defined by `Character#isValidCodePoint`.
   * @return The illegal Unicode code point
   */
  public int getCodePoint();

  /**
   * Returns the detail message string of this throwable.
   * @return the detail message string of this `Throwable` instance (which may be `null`).
   */
  public String getMessage();
}
