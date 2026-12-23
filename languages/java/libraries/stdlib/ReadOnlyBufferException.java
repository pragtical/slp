import java.nio.ReadOnlyBufferException;

/**
 * Unchecked exception thrown when a content-mutation method such as `put` or `compact` is invoked upon a read-only buffer.
 */
public class ReadOnlyBufferException extends UnsupportedOperationException {

  /**
   * Constructs an instance of this class.
   */
  public ReadOnlyBufferException();
}
