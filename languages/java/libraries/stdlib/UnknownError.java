/**
 * Thrown when an unknown but serious exception has occurred in the Java Virtual Machine.
 */
public class UnknownError extends VirtualMachineError {

  /**
   * Constructs an `UnknownError` with no detail message.
   */
  public UnknownError();

  /**
   * Constructs an `UnknownError` with the specified detail message.
   * @param s the detail message.
   */
  public UnknownError(String s);
}
