import java.lang.module.InvalidModuleDescriptorException;

/**
 * Thrown when reading a module descriptor and the module descriptor is found to be malformed or otherwise cannot be interpreted as a module descriptor.
 */
public class InvalidModuleDescriptorException extends RuntimeException {

  /**
   * Constructs an `InvalidModuleDescriptorException` with no detail message.
   */
  public InvalidModuleDescriptorException();

  /**
   * Constructs an `InvalidModuleDescriptorException` with the specified detail message.
   * @param msg The detail message; can be `null`
   */
  public InvalidModuleDescriptorException(String msg);
}
