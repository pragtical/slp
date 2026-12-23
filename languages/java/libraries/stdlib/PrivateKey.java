import java.security.PrivateKey;

/**
 * A private key.
 */
public interface PrivateKey extends AsymmetricKey, Destroyable {

  /**
   * The class fingerprint that is set to indicate serialization compatibility with a previous version of the class.
   */
  public static final long serialVersionUID;
}
