import java.security.KeyPair;

/**
 * This class is a simple holder for a key pair (a public key and a private key).
 */
public class KeyPair extends Serializable, BinaryEncodable {

  /**
   * Constructs a key pair from the given public key and private key.
   * @param publicKey the public key.
   * @param privateKey the private key.
   */
  public KeyPair(PublicKey publicKey, PrivateKey privateKey);

  /**
   * Returns a reference to the public key component of this key pair.
   * @return a reference to the public key.
   */
  public PublicKey getPublic();

  /**
   * Returns a reference to the private key component of this key pair.
   * @return a reference to the private key.
   */
  public PrivateKey getPrivate();
}
