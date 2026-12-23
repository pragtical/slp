import java.security.cert.PKIXBuilderParameters;

/**
 * Parameters used as input for the PKIX `CertPathBuilder` algorithm.
 */
public class PKIXBuilderParameters extends PKIXParameters {

  /**
   * Creates an instance of `PKIXBuilderParameters` with the specified `Set` of most-trusted CAs.
   * @param trustAnchors a `Set` of `TrustAnchor`s
   * @param targetConstraints a `CertSelector` specifying the constraints on the target certificate
   * @throws InvalidAlgorithmParameterException if `trustAnchors` is empty `(trustAnchors.isEmpty() == true)`
   * @throws NullPointerException if `trustAnchors` is `null`
   * @throws ClassCastException if any of the elements of `trustAnchors` are not of type `java.security.cert.TrustAnchor`
   */
  public PKIXBuilderParameters(Set<TrustAnchor> trustAnchors, CertSelector targetConstraints);

  /**
   * Creates an instance of `PKIXBuilderParameters` that populates the set of most-trusted CAs from the trusted certificate entries contained in the specified `KeyStore`.
   * @param keystore a `KeyStore` from which the set of most-trusted CAs will be populated
   * @param targetConstraints a `CertSelector` specifying the constraints on the target certificate
   * @throws KeyStoreException if `keystore` has not been initialized
   * @throws InvalidAlgorithmParameterException if `keystore` does not contain at least one trusted certificate entry
   * @throws NullPointerException if `keystore` is `null`
   */
  public PKIXBuilderParameters(KeyStore keystore, CertSelector targetConstraints);

  /**
   * Sets the value of the maximum number of non-self-issued intermediate certificates that may exist in a certification path.
   * @param maxPathLength the maximum number of non-self-issued intermediate certificates that may exist in a certification path
   * @throws InvalidParameterException if `maxPathLength` is set to a value less than -1
   */
  public void setMaxPathLength(int maxPathLength);

  /**
   * Returns the value of the maximum number of intermediate non-self-issued certificates that may exist in a certification path.
   * @return the maximum number of non-self-issued intermediate certificates that may exist in a certification path, or -1 if there is no limit
   */
  public int getMaxPathLength();

  /**
   * Returns a formatted string describing the parameters.
   * @return a formatted string describing the parameters
   */
  public String toString();
}
