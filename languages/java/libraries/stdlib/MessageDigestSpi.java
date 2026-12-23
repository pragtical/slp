import java.security.MessageDigestSpi;

/**
 * This class defines the Service Provider Interface (SPI) for the `MessageDigest` class, which provides the functionality of a message digest algorithm, such as MD5 or SHA.
 */
public class MessageDigestSpi {

  /**
   * Returns a clone if the implementation is cloneable.
   * @return a clone if the implementation is cloneable.
   * @throws CloneNotSupportedException if this is called on an implementation that does not support `Cloneable`.
   */
  public Object clone();
}
