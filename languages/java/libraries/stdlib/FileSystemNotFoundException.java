import java.nio.file.FileSystemNotFoundException;

/**
 * Runtime exception thrown when a file system cannot be found.
 */
public class FileSystemNotFoundException extends RuntimeException {

  /**
   * Constructs an instance of this class.
   */
  public FileSystemNotFoundException();

  /**
   * Constructs an instance of this class.
   * @param msg the detail message
   */
  public FileSystemNotFoundException(String msg);
}
