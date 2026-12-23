import java.security.interfaces.DSAKey;

/**
 * The interface to a DSA public or private key.
 */
public interface DSAKey {

  /**
   * Returns the DSA-specific key parameters.
   * @return the DSA-specific key parameters.
   */
  public DSAParams getParams();
}
