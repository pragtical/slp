import java.nio.charset.CodingErrorAction;

/**
 * A typesafe enumeration for coding-error actions.
 */
public class CodingErrorAction {

  /**
   * Action indicating that a coding error is to be handled by dropping the erroneous input and resuming the coding operation.
   */
  public static final CodingErrorAction IGNORE;

  /**
   * Action indicating that a coding error is to be handled by dropping the erroneous input, appending the coder's replacement value to the output buffer, and resuming the coding operation.
   */
  public static final CodingErrorAction REPLACE;

  /**
   * Action indicating that a coding error is to be reported, either by returning a `CoderResult` object or by throwing a `CharacterCodingException`, whichever is appropriate for the method implementing the coding process.
   */
  public static final CodingErrorAction REPORT;

  /**
   * Returns a string describing this action.
   * @return A descriptive string
   */
  public String toString();
}
