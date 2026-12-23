import java.nio.file.FileSystemLoopException;

/**
 * Checked exception thrown when a file system loop, or cycle, is encountered.
 */
public class FileSystemLoopException extends FileSystemException {

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file causing the cycle or `null` if not known
   */
  public FileSystemLoopException(String file);
}
