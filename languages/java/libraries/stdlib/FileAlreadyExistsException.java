import java.nio.file.FileAlreadyExistsException;

/**
 * Checked exception thrown when an attempt is made to create a file or directory and a file of that name already exists.
 */
public class FileAlreadyExistsException extends FileSystemException {

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known
   */
  public FileAlreadyExistsException(String file);

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known
   * @param other a string identifying the other file or `null` if not known
   * @param reason a reason message with additional information or `null`
   */
  public FileAlreadyExistsException(String file, String other, String reason);
}
