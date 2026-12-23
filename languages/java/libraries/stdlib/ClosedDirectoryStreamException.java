import java.nio.file.ClosedDirectoryStreamException;

/**
 * Unchecked exception thrown when an attempt is made to invoke an operation on a directory stream that is closed.
 */
public class ClosedDirectoryStreamException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public ClosedDirectoryStreamException();
}
