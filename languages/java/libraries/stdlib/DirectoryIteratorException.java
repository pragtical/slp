import java.nio.file.DirectoryIteratorException;

/**
 * Runtime exception thrown if an I/O error is encountered when iterating over the entries in a directory.
 */
public class DirectoryIteratorException extends ConcurrentModificationException {

  /**
   * Constructs an instance of this class.
   * @param cause the `IOException` that caused the directory iteration to fail
   * @throws NullPointerException if the cause is `null`
   */
  public DirectoryIteratorException(IOException cause);

  /**
   * Returns the cause of this exception.
   * @return the cause
   */
  public IOException getCause();
}
