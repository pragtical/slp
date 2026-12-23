import java.nio.file.NotLinkException;

/**
 * Checked exception thrown when a file system operation fails because a file is not a symbolic link.
 */
public class NotLinkException extends FileSystemException {

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known
   */
  public NotLinkException(String file);

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known
   * @param other a string identifying the other file or `null` if not known
   * @param reason a reason message with additional information or `null`
   */
  public NotLinkException(String file, String other, String reason);
}
