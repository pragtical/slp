/**
 * Thrown when the "verifier" detects that a class file, though well formed, contains some sort of internal inconsistency or security problem.
 */
public class VerifyError extends LinkageError {

  /**
   * Constructs an `VerifyError` with no detail message.
   */
  public VerifyError();

  /**
   * Constructs an `VerifyError` with the specified detail message.
   * @param s the detail message.
   */
  public VerifyError(String s);
}
