import java.security.SecureRandomSpi;

/**
 * This class defines the Service Provider Interface (SPI) for the `SecureRandom` class.
 */
public class SecureRandomSpi extends Serializable {

  /**
   * Returns a Human-readable string representation of this `SecureRandom`.
   * @return the string representation
   */
  public String toString();
}
