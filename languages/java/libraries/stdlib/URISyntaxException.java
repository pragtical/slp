import java.net.URISyntaxException;

/**
 * Checked exception thrown to indicate that a string could not be parsed as a URI reference.
 */
public class URISyntaxException extends Exception {

  /**
   * Constructs an instance from the given input string, reason, and error index.
   * @param input The input string
   * @param reason A string explaining why the input could not be parsed
   * @param index The index at which the parse error occurred, or `-1` if the index is not known
   * @throws NullPointerException If either the input or reason strings are `null`
   * @throws IllegalArgumentException If the error index is less than `-1`
   */
  public URISyntaxException(String input, String reason, int index);

  /**
   * Constructs an instance from the given input string and reason.
   * @param input The input string
   * @param reason A string explaining why the input could not be parsed
   * @throws NullPointerException If either the input or reason strings are `null`
   */
  public URISyntaxException(String input, String reason);

  /**
   * Returns the input string.
   * @return The input string
   */
  public String getInput();

  /**
   * Returns a string explaining why the input string could not be parsed.
   * @return The reason string
   */
  public String getReason();

  /**
   * Returns an index into the input string of the position at which the parse error occurred, or `-1` if this position is not known.
   * @return The error index
   */
  public int getIndex();

  /**
   * Returns a string describing the parse error.
   * @return A string describing the parse error
   */
  public String getMessage();
}
