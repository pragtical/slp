import java.nio.channels.UnsupportedAddressTypeException;

/**
 * Unchecked exception thrown when an attempt is made to bind or connect to a socket address of a type that is not supported.
 */
public class UnsupportedAddressTypeException extends IllegalArgumentException {

  /**
   * Constructs an instance of this class.
   */
  public UnsupportedAddressTypeException();
}
