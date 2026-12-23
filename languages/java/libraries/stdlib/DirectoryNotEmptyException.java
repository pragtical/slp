import java.nio.file.DirectoryNotEmptyException;

/**
 * Checked exception thrown when a file system operation fails because a directory is not empty.
 */
public class DirectoryNotEmptyException extends FileSystemException {

  /**
   * Constructs an instance of this class.
   * @param dir a string identifying the directory or `null` if not known
   */
  public DirectoryNotEmptyException(String dir);
}
