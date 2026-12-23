import java.security.Key;

/**
 * The `Key` interface is the top-level interface for all keys.
 */
public interface Key extends Serializable {

  /**
   * The class fingerprint that is set to indicate serialization compatibility with a previous version of the class.
   */
  public static final long serialVersionUID;

  /**
   * Returns the standard algorithm name for this key.
   * @return the name of the algorithm associated with this key.
   */
  public String getAlgorithm();

  /**
   * Returns the name of the primary encoding format of this key, or `null` if this key does not support encoding.
   * @return the primary encoding format of the key.
   */
  public String getFormat();

  /**
   * Returns the key in its primary encoding format, or `null` if this key does not support encoding.
   * @return the encoded key, or `null` if the key does not support encoding.
   */
  public byte[] getEncoded();
}
