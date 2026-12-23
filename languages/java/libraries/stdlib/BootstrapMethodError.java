/**
 * Thrown to indicate that an `invokedynamic` instruction or a dynamic constant failed to resolve its bootstrap method and arguments, or for `invokedynamic` instruction the bootstrap method has failed to provide a `call site` with a `target` of the correct `method type`, or for a dynamic constant the bootstrap method has failed to provide a constant value of the required type.
 */
public class BootstrapMethodError extends LinkageError {

  /**
   * Constructs a `BootstrapMethodError` with no detail message.
   */
  public BootstrapMethodError();

  /**
   * Constructs a `BootstrapMethodError` with the specified detail message.
   * @param s the detail message.
   */
  public BootstrapMethodError(String s);

  /**
   * Constructs a `BootstrapMethodError` with the specified detail message and cause.
   * @param s the detail message.
   * @param cause the cause, may be `null`.
   */
  public BootstrapMethodError(String s, Throwable cause);

  /**
   * Constructs a `BootstrapMethodError` with the specified cause.
   * @param cause the cause, may be `null`.
   */
  public BootstrapMethodError(Throwable cause);
}
