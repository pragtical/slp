import java.security.Signer;

/**
 * This class is used to represent an Identity that can also digitally sign data.
 */
public class Signer extends Identity {

  /**
   * Returns this signer's private key.
   * @return this signer's private key, or `null` if the private key has not yet been set.
   */
  public PrivateKey getPrivateKey();

  /**
   * Sets the key pair (public key and private key) for this `Signer`.
   * @param pair an initialized key pair.
   * @throws InvalidParameterException if the key pair is not properly initialized.
   * @throws KeyException if the key pair cannot be set for any other reason.
   */
  public void setKeyPair(KeyPair pair);

  /**
   * Returns a string of information about the `Signer`.
   * @return a string of information about the `Signer`.
   */
  public String toString();
}
