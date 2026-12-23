import java.nio.file.ProviderMismatchException;

/**
 * Unchecked exception thrown when an attempt is made to invoke a method on an object created by one file system provider with a parameter created by a different file system provider.
 */
public class ProviderMismatchException extends IllegalArgumentException {

  /**
   * Constructs an instance of this class.
   */
  public ProviderMismatchException();

  /**
   * Constructs an instance of this class.
   * @param msg the detail message
   */
  public ProviderMismatchException(String msg);
}
