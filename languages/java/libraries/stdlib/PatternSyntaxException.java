import java.util.regex.PatternSyntaxException;

/**
 * Unchecked exception thrown to indicate a syntax error in a regular-expression pattern.
 */
public class PatternSyntaxException extends IllegalArgumentException {

  /**
   * Constructs a new instance of this class.
   * @param desc A description of the error
   * @param regex The erroneous pattern
   * @param index The approximate index in the pattern of the error, or `-1` if the index is not known
   */
  public PatternSyntaxException(String desc, String regex, int index);

  /**
   * Retrieves the error index.
   * @return The approximate index in the pattern of the error, or `-1` if the index is not known
   */
  public int getIndex();

  /**
   * Retrieves the description of the error.
   * @return The description of the error
   */
  public String getDescription();

  /**
   * Retrieves the erroneous regular-expression pattern.
   * @return The erroneous pattern
   */
  public String getPattern();

  /**
   * Returns a multi-line string containing the description of the syntax error and its index, the erroneous regular-expression pattern, and a visual indication of the error index within the pattern.
   * @return The full detail message
   */
  public String getMessage();
}
