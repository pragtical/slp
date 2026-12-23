import java.nio.file.InvalidPathException;

/**
 * Unchecked exception thrown when path string cannot be converted into a `Path` because the path string contains invalid characters, or the path string is invalid for other file system specific reasons.
 */
public class InvalidPathException extends IllegalArgumentException {

  /**
   * Constructs an instance from the given input string, reason, and error index.
   * @param input the input string
   * @param reason a string explaining why the input was rejected
   * @param index the index at which the error occurred, or `-1` if the index is not known
   * @throws NullPointerException if either the input or reason strings are `null`
   * @throws IllegalArgumentException if the error index is less than `-1`
   */
  public InvalidPathException(String input, String reason, int index);

  /**
   * Constructs an instance from the given input string and reason.
   * @param input the input string
   * @param reason a string explaining why the input was rejected
   * @throws NullPointerException if either the input or reason strings are `null`
   */
  public InvalidPathException(String input, String reason);

  /**
   * Returns the input string.
   * @return the input string
   */
  public String getInput();

  /**
   * Returns a string explaining why the input string was rejected.
   * @return the reason string
   */
  public String getReason();

  /**
   * Returns an index into the input string of the position at which the error occurred, or `-1` if this position is not known.
   * @return the error index
   */
  public int getIndex();

  /**
   * Returns a string describing the error.
   * @return a string describing the error
   */
  public String getMessage();
}
