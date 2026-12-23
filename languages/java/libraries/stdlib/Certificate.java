import java.security.Certificate;

/**
 * This is an interface of abstract methods for managing a variety of identity certificates.
 */
public interface Certificate {

  /**
   * Returns the guarantor of the certificate, that is, the principal guaranteeing that the public key associated with this certificate is that of the principal associated with this certificate.
   * @return the guarantor which guaranteed the principal-key binding.
   */
  public Principal getGuarantor();

  /**
   * Returns the principal of the principal-key pair being guaranteed by the guarantor.
   * @return the principal to which this certificate is bound.
   */
  public Principal getPrincipal();

  /**
   * Returns the key of the principal-key pair being guaranteed by the guarantor.
   * @return the public key that this certificate certifies belongs to a particular principal.
   */
  public PublicKey getPublicKey();

  /**
   * Encodes the certificate to an output stream in a format that can be decoded by the `decode` method.
   * @param stream the output stream to which to encode the certificate.
   * @throws KeyException if the certificate is not properly initialized, or data is missing, etc.
   * @throws IOException if a stream exception occurs while trying to output the encoded certificate to the output stream.
   */
  public void encode(OutputStream stream);

  /**
   * Decodes a certificate from an input stream.
   * @param stream the input stream from which to fetch the data being decoded.
   * @throws KeyException if the certificate is not properly initialized, or data is missing, etc.
   * @throws IOException if an exception occurs while trying to input the encoded certificate from the input stream.
   */
  public void decode(InputStream stream);

  /**
   * Returns the name of the coding format.
   * @return the name of the coding format.
   */
  public String getFormat();

  /**
   * Returns a string that represents the contents of the certificate.
   * @param detailed whether or not to give detailed information about the certificate
   * @return a string representing the contents of the certificate
   */
  public String toString(boolean detailed);
}

/**
 * Abstract class for managing a variety of identity certificates.
 */
public class Certificate extends Serializable {

  /**
   * Returns the type of this certificate.
   * @return the type of this certificate.
   */
  public String getType();

  /**
   * Compares this certificate for equality with the specified object.
   * @param other the object to test for equality with this certificate.
   * @return true iff the encoded forms of the two certificates match, false otherwise.
   */
  public boolean equals(Object other);

  /**
   * {@return the hashcode value for this certificate from its encoded form}
   */
  public int hashCode();

  /**
   * Returns the encoded form of this certificate.
   * @return the encoded form of this certificate
   * @throws CertificateEncodingException if an encoding error occurs.
   */
  public byte[] getEncoded();

  /**
   * Verifies that this certificate was signed using the private key that corresponds to the specified public key.
   * @param key the PublicKey used to carry out the verification.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws NoSuchProviderException if there's no default provider.
   * @throws SignatureException on signature errors.
   * @throws CertificateException on encoding errors.
   */
  public void verify(PublicKey key);

  /**
   * Verifies that this certificate was signed using the private key that corresponds to the specified public key.
   * @param key the PublicKey used to carry out the verification.
   * @param sigProvider the name of the signature provider.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws NoSuchProviderException on incorrect provider.
   * @throws SignatureException on signature errors.
   * @throws CertificateException on encoding errors.
   */
  public void verify(PublicKey key, String sigProvider);

  /**
   * Verifies that this certificate was signed using the private key that corresponds to the specified public key.
   * @param key the PublicKey used to carry out the verification.
   * @param sigProvider the signature provider.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws SignatureException on signature errors.
   * @throws CertificateException on encoding errors.
   * @throws UnsupportedOperationException if the method is not supported
   */
  public void verify(PublicKey key, Provider sigProvider);

  /**
   * Returns a string representation of this certificate.
   * @return a string representation of this certificate.
   */
  public String toString();

  /**
   * Gets the public key from this certificate.
   * @return the public key.
   */
  public PublicKey getPublicKey();
}

/**
 * Abstract class for managing a variety of identity certificates.
 */
public class Certificate {

  /**
   * Compares this certificate for equality with the specified object.
   * @param obj the object to test for equality with this certificate.
   * @return true if the encoded forms of the two certificates match, false otherwise.
   */
  public boolean equals(Object obj);

  /**
   * {@return a hashcode value for this certificate from its encoded form}
   */
  public int hashCode();

  /**
   * Returns the encoded form of this certificate.
   * @return encoded form of this certificate
   * @throws CertificateEncodingException on internal certificate encoding failure
   */
  public byte[] getEncoded();

  /**
   * Verifies that this certificate was signed using the private key that corresponds to the specified public key.
   * @param key the PublicKey used to carry out the verification.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws NoSuchProviderException if there's no default provider.
   * @throws SignatureException on signature errors.
   * @throws CertificateException on encoding errors.
   */
  public void verify(PublicKey key);

  /**
   * Verifies that this certificate was signed using the private key that corresponds to the specified public key.
   * @param key the PublicKey used to carry out the verification.
   * @param sigProvider the name of the signature provider.
   * @throws NoSuchAlgorithmException on unsupported signature algorithms.
   * @throws InvalidKeyException on incorrect key.
   * @throws NoSuchProviderException on incorrect provider.
   * @throws SignatureException on signature errors.
   * @throws CertificateException on encoding errors.
   */
  public void verify(PublicKey key, String sigProvider);

  /**
   * Returns a string representation of this certificate.
   * @return a string representation of this certificate.
   */
  public String toString();

  /**
   * Gets the public key from this certificate.
   * @return the public key.
   */
  public PublicKey getPublicKey();
}
