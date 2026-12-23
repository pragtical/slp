import java.nio.BufferOverflowException;

/**
 * Unchecked exception thrown when a relative put operation reaches the target buffer's limit.
 */
public class BufferOverflowException extends RuntimeException {

  /**
   * Constructs an instance of this class.
   */
  public BufferOverflowException();
}
