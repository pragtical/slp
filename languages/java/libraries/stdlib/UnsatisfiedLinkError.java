/**
 * Thrown if the Java Virtual Machine cannot find an appropriate native-language definition of a method declared `native`.
 */
public class UnsatisfiedLinkError extends LinkageError {

  /**
   * Constructs an `UnsatisfiedLinkError` with no detail message.
   */
  public UnsatisfiedLinkError();

  /**
   * Constructs an `UnsatisfiedLinkError` with the specified detail message.
   * @param s the detail message.
   */
  public UnsatisfiedLinkError(String s);
}
