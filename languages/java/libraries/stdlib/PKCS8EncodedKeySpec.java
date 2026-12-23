import java.security.spec.PKCS8EncodedKeySpec;

/**
 * This class represents the ASN.1 encoding of a private key, encoded according to the ASN.1 type `OneAsymmetricKey`.
 */
public class PKCS8EncodedKeySpec extends EncodedKeySpec, BinaryEncodable {

  /**
   * Creates a new `PKCS8EncodedKeySpec` with the given encoded key.
   * @param encodedKey the key, which is assumed to be encoded according to the PKCS #8 standard. The contents of the array are copied to protect against subsequent modification.
   * @throws NullPointerException if `encodedKey` is null.
   */
  public PKCS8EncodedKeySpec(byte[] encodedKey);

  /**
   * Creates a new `PKCS8EncodedKeySpec` with the given encoded key and algorithm.
   * @param encodedKey the key, which is assumed to be encoded according to the PKCS #8 standard. The contents of the array are copied to protect against subsequent modification.
   * @param algorithm the algorithm name of the encoded private key. See the AsymmetricKey Algorithms section in the Java Security Standard Algorithm Names Specification for information about standard asymmetric key algorithm names.
   * @throws NullPointerException if `encodedKey` or `algorithm` is null.
   * @throws IllegalArgumentException if `algorithm` is the empty string `""`
   */
  public PKCS8EncodedKeySpec(byte[] encodedKey, String algorithm);

  /**
   * Returns the key bytes, encoded according to the PKCS #8 standard.
   * @return the PKCS #8 encoding of the key. Returns a new array each time this method is called.
   */
  public byte[] getEncoded();

  /**
   * Returns the name of the encoding format associated with this key specification.
   * @return the string `"PKCS#8"`.
   */
  public String getFormat();
}
