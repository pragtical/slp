import java.time.format.DateTimeParseException;

/**
 * An exception thrown when an error occurs during parsing.
 */
public class DateTimeParseException extends DateTimeException {

  /**
   * Constructs a new exception with the specified message.
   * @param message the message to use for this exception, may be null
   * @param parsedData the parsed text, should not be null
   * @param errorIndex the index in the parsed string that was invalid, should be a valid index
   */
  public DateTimeParseException(String message, CharSequence parsedData, int errorIndex);

  /**
   * Constructs a new exception with the specified message and cause.
   * @param message the message to use for this exception, may be null
   * @param parsedData the parsed text, should not be null
   * @param errorIndex the index in the parsed string that was invalid, should be a valid index
   * @param cause the cause exception, may be null
   */
  public DateTimeParseException(String message, CharSequence parsedData, int errorIndex, Throwable cause);

  /**
   * Returns the string that was being parsed.
   * @return the string that was being parsed, should not be null.
   */
  public String getParsedString();

  /**
   * Returns the index where the error was found.
   * @return the index in the parsed string that was invalid, should be a valid index
   */
  public int getErrorIndex();
}
