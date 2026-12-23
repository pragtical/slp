import java.nio.file.NotDirectoryException;

/**
 * Checked exception thrown when a file system operation, intended for a directory, fails because the file is not a directory.
 */
public class NotDirectoryException extends FileSystemException {

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known
   */
  public NotDirectoryException(String file);
}
