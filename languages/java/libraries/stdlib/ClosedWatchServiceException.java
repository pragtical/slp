import java.nio.file.ClosedWatchServiceException;

/**
 * Unchecked exception thrown when an attempt is made to invoke an operation on a watch service that is closed.
 */
public class ClosedWatchServiceException extends IllegalStateException {

  /**
   * Constructs an instance of this class.
   */
  public ClosedWatchServiceException();
}
