import java.nio.file.NoSuchFileException;

/**
 * Checked exception thrown when an attempt is made to access a file that does not exist.
 */
public class NoSuchFileException extends FileSystemException {

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known.
   */
  public NoSuchFileException(String file);

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known.
   * @param other a string identifying the other file or `null` if not known.
   * @param reason a reason message with additional information or `null`
   */
  public NoSuchFileException(String file, String other, String reason);
}
