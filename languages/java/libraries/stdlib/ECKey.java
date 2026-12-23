import java.security.interfaces.ECKey;

/**
 * The interface to an elliptic curve (EC) key.
 */
public interface ECKey {

  /**
   * Returns the domain parameters associated with this key.
   * @return the associated domain parameters.
   */
  public ECParameterSpec getParams();
}
