import javax.crypto.SecretKey;

/**
 * A secret (symmetric) key.
 */
public interface SecretKey extends Key, Destroyable {

  /**
   * The class fingerprint that is set to indicate serialization compatibility since J2SE 1.4.
   */
  public static final long serialVersionUID;
}
