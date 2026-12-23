import java.nio.file.ClosedFileSystemException;

/**
 * Unchecked exception thrown when an attempt is made to invoke an operation on a file and the file system is closed.
 */
public class ClosedFileSystemException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public ClosedFileSystemException();
}
