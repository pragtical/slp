import java.nio.file.FileSystemException;

/**
 * Thrown when a file system operation fails on one or two files.
 */
public class FileSystemException extends IOException {

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known.
   */
  public FileSystemException(String file);

  /**
   * Constructs an instance of this class.
   * @param file a string identifying the file or `null` if not known.
   * @param other a string identifying the other file or `null` if there isn't another file or if not known
   * @param reason a reason message with additional information or `null`
   */
  public FileSystemException(String file, String other, String reason);

  /**
   * Returns the file used to create this exception.
   * @return the file (can be `null`)
   */
  public String getFile();

  /**
   * Returns the other file used to create this exception.
   * @return the other file (can be `null`)
   */
  public String getOtherFile();

  /**
   * Returns the string explaining why the file system operation failed.
   * @return the string explaining why the file system operation failed
   */
  public String getReason();

  /**
   * Returns the detail message string.
   */
  public String getMessage();
}
