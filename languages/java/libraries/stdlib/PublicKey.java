import java.security.PublicKey;

/**
 * A public key.
 */
public interface PublicKey extends AsymmetricKey {

  /**
   * The class fingerprint that is set to indicate serialization compatibility with a previous version of the class.
   */
  public static final long serialVersionUID;
}
