/**
 * Thrown when a stack overflow occurs because an application recurses too deeply.
 */
public class StackOverflowError extends VirtualMachineError {

  /**
   * Constructs a `StackOverflowError` with no detail message.
   */
  public StackOverflowError();

  /**
   * Constructs a `StackOverflowError` with the specified detail message.
   * @param s the detail message.
   */
  public StackOverflowError(String s);
}
