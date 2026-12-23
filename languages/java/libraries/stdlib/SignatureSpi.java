import java.security.SignatureSpi;

/**
 * This class defines the Service Provider Interface (SPI) for the `Signature` class, which is used to provide the functionality of a digital signature algorithm.
 */
public class SignatureSpi {

  /**
   * Returns a clone if the implementation is cloneable.
   * @return a clone if the implementation is cloneable.
   * @throws CloneNotSupportedException if this is called on an implementation that does not support `Cloneable`.
   */
  public Object clone();
}
