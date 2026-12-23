import java.security.spec.X509EncodedKeySpec;

/**
 * This class represents the ASN.1 encoding of a public key, encoded according to the ASN.1 type `SubjectPublicKeyInfo`.
 */
public class X509EncodedKeySpec extends EncodedKeySpec, BinaryEncodable {

  /**
   * Creates a new `X509EncodedKeySpec` with the given encoded key.
   * @param encodedKey the key, which is assumed to be encoded according to the X.509 standard. The contents of the array are copied to protect against subsequent modification.
   * @throws NullPointerException if `encodedKey` is null.
   */
  public X509EncodedKeySpec(byte[] encodedKey);

  /**
   * Creates a new `X509EncodedKeySpec` with the given encoded key.
   * @param encodedKey the key, which is assumed to be encoded according to the X.509 standard. The contents of the array are copied to protect against subsequent modification.
   * @param algorithm the algorithm name of the encoded public key. See the AsymmetricKey Algorithms section in the Java Security Standard Algorithm Names Specification for information about standard asymmetric key algorithm names.
   * @throws NullPointerException if `encodedKey` or `algorithm` is null.
   * @throws IllegalArgumentException if `algorithm` is the empty string `""`
   */
  public X509EncodedKeySpec(byte[] encodedKey, String algorithm);

  /**
   * Returns the key bytes, encoded according to the X.509 standard.
   * @return the X.509 encoding of the key. Returns a new array each time this method is called.
   */
  public byte[] getEncoded();

  /**
   * Returns the name of the encoding format associated with this key specification.
   * @return the string `"X.509"`.
   */
  public String getFormat();
}
