import java.text.ParseException;

/**
 * Signals that an error has been reached unexpectedly while parsing.
 */
public class ParseException extends Exception {

  /**
   * Constructs a ParseException with the specified detail message and offset.
   * @param s the detail message
   * @param errorOffset the position where the error is found while parsing.
   */
  public ParseException(String s, int errorOffset);

  /**
   * Returns the position where the error was found.
   * @return the position where the error was found
   */
  public int getErrorOffset();
}
