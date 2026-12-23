import java.nio.file.ProviderNotFoundException;

/**
 * Runtime exception thrown when a provider of the required type cannot be found.
 */
public class ProviderNotFoundException extends RuntimeException {

  /**
   * Constructs an instance of this class.
   */
  public ProviderNotFoundException();

  /**
   * Constructs an instance of this class.
   * @param msg the detail message
   */
  public ProviderNotFoundException(String msg);
}
