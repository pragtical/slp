import java.security.spec.EdECPrivateKeySpec;

/**
 * A class representing elliptic curve private keys as defined in RFC 8032: Edwards-Curve Digital Signature Algorithm (EdDSA), including the curve and other algorithm parameters.
 */
public class EdECPrivateKeySpec extends KeySpec {

  /**
   * Construct a private key spec using the supplied parameters and bit string.
   * @param params the algorithm parameters.
   * @param bytes the key as a byte array. This array is copied to protect against subsequent modification.
   * @throws NullPointerException if `params` or `bytes` is null.
   */
  public EdECPrivateKeySpec(NamedParameterSpec params, byte[] bytes);

  /**
   * Get the algorithm parameters that define the curve and other settings.
   * @return the algorithm parameters.
   */
  public NamedParameterSpec getParams();

  /**
   * Get the byte array representing the private key.
   * @return the private key as a byte array.
   */
  public byte[] getBytes();
}
