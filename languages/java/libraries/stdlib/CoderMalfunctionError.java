import java.nio.charset.CoderMalfunctionError;

/**
 * Error thrown when the `decodeLoop` method of a `CharsetDecoder`, or the `encodeLoop` method of a `CharsetEncoder`, throws an unexpected exception.
 */
public class CoderMalfunctionError extends Error {

  /**
   * Initializes an instance of this class.
   * @param cause The unexpected exception that was thrown
   */
  public CoderMalfunctionError(Exception cause);
}
