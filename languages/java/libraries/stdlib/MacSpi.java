import javax.crypto.MacSpi;

/**
 * This class defines the Service Provider Interface (SPI) for the `Mac` class.
 */
public class MacSpi {

  /**
   * Returns a clone if the implementation is cloneable.
   * @return a clone if the implementation is cloneable.
   * @throws CloneNotSupportedException if this is called on an implementation that does not support `Cloneable`.
   */
  public Object clone();
}
