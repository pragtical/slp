/**
 * Thrown to indicate an unexpected failure in pattern matching.
 */
public class MatchException extends RuntimeException {

  /**
   * Constructs an `MatchException` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public MatchException(String message, Throwable cause);
}
