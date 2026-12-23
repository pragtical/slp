import javax.crypto.interfaces.DHKey;

/**
 * The interface to a Diffie-Hellman key.
 */
public interface DHKey {

  /**
   * Returns the key parameters.
   * @return the key parameters
   */
  public DHParameterSpec getParams();
}
