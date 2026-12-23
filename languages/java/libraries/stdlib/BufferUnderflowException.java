import java.nio.BufferUnderflowException;

/**
 * Unchecked exception thrown when a relative get operation reaches the source buffer's limit.
 */
public class BufferUnderflowException extends RuntimeException {

  /**
   * Constructs an instance of this class.
   */
  public BufferUnderflowException();
}
