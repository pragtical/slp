import java.util.IllformedLocaleException;

/**
 * Thrown by methods in `Locale` and `Locale.Builder` to indicate that an argument is not a well-formed BCP 47 tag.
 */
public class IllformedLocaleException extends RuntimeException {

  /**
   * Constructs a new `IllformedLocaleException` with no detail message and -1 as the error index.
   */
  public IllformedLocaleException();

  /**
   * Constructs a new `IllformedLocaleException` with the given message and -1 as the error index.
   * @param message the message
   */
  public IllformedLocaleException(String message);

  /**
   * Constructs a new `IllformedLocaleException` with the given message and the error index.
   * @param message the message
   * @param errorIndex the index
   */
  public IllformedLocaleException(String message, int errorIndex);

  /**
   * Returns the index where the error was found.
   * @return the error index
   */
  public int getErrorIndex();
}
