/**
 * Thrown to indicate some unexpected internal error has occurred in the Java Virtual Machine.
 */
public class InternalError extends VirtualMachineError {

  /**
   * Constructs an `InternalError` with no detail message.
   */
  public InternalError();

  /**
   * Constructs an `InternalError` with the specified detail message.
   * @param message the detail message.
   */
  public InternalError(String message);

  /**
   * Constructs an `InternalError` with the specified detail message and cause.
   * @param message the detail message (which is saved for later retrieval by the `#getMessage()` method).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public InternalError(String message, Throwable cause);

  /**
   * Constructs an `InternalError` with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (which is saved for later retrieval by the `#getCause()` method). (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public InternalError(Throwable cause);
}
