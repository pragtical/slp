import java.util.ServiceConfigurationError;

/**
 * Error thrown when something goes wrong while locating, loading, or instantiating a service provider.
 */
public class ServiceConfigurationError extends Error {

  /**
   * Constructs a new instance with the specified message.
   * @param msg The message, or `null` if there is no message
   */
  public ServiceConfigurationError(String msg);

  /**
   * Constructs a new instance with the specified message and cause.
   * @param msg The message, or `null` if there is no message
   * @param cause The cause, or `null` if the cause is nonexistent or unknown
   */
  public ServiceConfigurationError(String msg, Throwable cause);
}
