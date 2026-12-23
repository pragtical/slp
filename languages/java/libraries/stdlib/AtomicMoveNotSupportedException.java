import java.nio.file.AtomicMoveNotSupportedException;

/**
 * Checked exception thrown when a file cannot be moved as an atomic file system operation.
 */
public class AtomicMoveNotSupportedException extends FileSystemException {

  /**
   * Constructs an instance of this class.
   * @param source a string identifying the source file or `null` if not known
   * @param target a string identifying the target file or `null` if not known
   * @param reason a reason message with additional information or `null`
   */
  public AtomicMoveNotSupportedException(String source, String target, String reason);
}
