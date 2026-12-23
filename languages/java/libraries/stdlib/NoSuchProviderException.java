import java.security.NoSuchProviderException;

/**
 * This exception is thrown when a particular security provider is requested but is not available in the environment.
 */
public class NoSuchProviderException extends GeneralSecurityException {

  /**
   * Constructs a `NoSuchProviderException` with no detail message.
   */
  public NoSuchProviderException();

  /**
   * Constructs a `NoSuchProviderException` with the specified detail message.
   * @param msg the detail message.
   */
  public NoSuchProviderException(String msg);
}
