import java.nio.file.AccessDeniedException;

/**
 * Checked exception thrown when a file system operation is denied, typically due to a file permission or other access check.
 */
public class AccessDeniedException extends FileSystemException {

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known
   */
  public AccessDeniedException(String file);

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known
   * @param other a string identifying the other file or `null` if not known
   * @param reason a reason message with additional information or `null`
   */
  public AccessDeniedException(String file, String other, String reason);
}
