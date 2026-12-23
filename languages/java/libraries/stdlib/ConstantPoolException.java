import java.lang.classfile.constantpool.ConstantPoolException;

/**
 * Thrown to indicate that requested entry cannot be obtained from the constant pool or the bootstrap method table.
 */
public class ConstantPoolException extends IllegalArgumentException {

  /**
   * Constructs a `ConstantPoolException` with no detail message.
   */
  public ConstantPoolException();

  /**
   * Constructs a `ConstantPoolException` with the specified detail message.
   * @param message the detail message, may be `null` for no detail message
   */
  public ConstantPoolException(String message);

  /**
   * Constructs a `ConstantPoolException` with the specified cause and a detail message of `cause == null ? null : cause.toString()`.
   * @param cause the cause, may be `null` for nonexistent or unknown cause
   */
  public ConstantPoolException(Throwable cause);

  /**
   * Constructs a `ConstantPoolException` with the specified detail message and cause.
   * @param message the detail message, may be `null` for no detail message
   * @param cause the cause, may be `null` for nonexistent or unknown cause
   */
  public ConstantPoolException(String message, Throwable cause);
}
