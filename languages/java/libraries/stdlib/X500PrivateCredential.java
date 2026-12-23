import javax.security.auth.x500.X500PrivateCredential;

/**
 * This class represents an `X500PrivateCredential`.
 */
public class X500PrivateCredential extends Destroyable {

  /**
   * Creates an X500PrivateCredential that associates an X.509 certificate, a private key and the KeyStore alias.
   * @param cert X509Certificate
   * @param key PrivateKey for the certificate
   * @throws IllegalArgumentException if either `cert` or `key` is null
   */
  public X500PrivateCredential(X509Certificate cert, PrivateKey key);

  /**
   * Creates an X500PrivateCredential that associates an X.509 certificate, a private key and the KeyStore alias.
   * @param cert X509Certificate
   * @param key PrivateKey for the certificate
   * @param alias KeyStore alias
   * @throws IllegalArgumentException if either `cert`, `key` or `alias` is null
   */
  public X500PrivateCredential(X509Certificate cert, PrivateKey key, String alias);

  /**
   * Returns the X.509 certificate.
   * @return the X509Certificate
   */
  public X509Certificate getCertificate();

  /**
   * Returns the PrivateKey.
   * @return the PrivateKey
   */
  public PrivateKey getPrivateKey();

  /**
   * Returns the KeyStore alias.
   * @return the KeyStore alias
   */
  public String getAlias();

  /**
   * Clears the references to the X.509 certificate, private key and the KeyStore alias in this object.
   */
  public void destroy();

  /**
   * Determines if the references to the X.509 certificate and private key in this object have been cleared.
   * @return true if X509Certificate and the PrivateKey are null
   */
  public boolean isDestroyed();
}
