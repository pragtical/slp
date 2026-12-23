import java.lang.classfile.Signature;

/**
 * Models generic Java type signatures, as defined in JVMS 4.7.9.1.
 */
public interface Signature {

  /**
   * Returns the raw signature string.
   */
  public String signatureString();

  /**
   * Parses a Java type signature from a raw string.
   * @param javaTypeSignature raw Java type signature string
   * @return a Java type signature
   * @throws IllegalArgumentException if the string is not a valid Java type signature string
   */
  public static Signature parseFrom(String javaTypeSignature);

  /**
   * Returns a Java type signature from a field descriptor.
   * @param classDesc the symbolic description of the Java type
   * @throws IllegalArgumentException if the field descriptor cannot be `denoted`
   */
  public static Signature of(ClassDesc classDesc);
}

/**
 * The `Signature` class is used to provide applications the functionality of a digital signature algorithm.
 */
public class Signature extends SignatureSpi {

  /**
   * Returns a `Signature` object that implements the specified signature algorithm.
   * @param algorithm the standard name of the algorithm requested. See the Signature section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @return the new `Signature` object
   * @throws NoSuchAlgorithmException if no `Provider` supports a `Signature` implementation for the specified algorithm
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static Signature getInstance(String algorithm);

  /**
   * Returns a `Signature` object that implements the specified signature algorithm.
   * @param algorithm the name of the algorithm requested. See the Signature section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the name of the provider.
   * @return the new `Signature` object
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws NoSuchAlgorithmException if a `SignatureSpi` implementation for the specified algorithm is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static Signature getInstance(String algorithm, String provider);

  /**
   * Returns a `Signature` object that implements the specified signature algorithm.
   * @param algorithm the name of the algorithm requested. See the Signature section in the Java Security Standard Algorithm Names Specification for information about standard algorithm names.
   * @param provider the provider.
   * @return the new `Signature` object
   * @throws IllegalArgumentException if the provider is `null`
   * @throws NoSuchAlgorithmException if a `SignatureSpi` implementation for the specified algorithm is not available from the specified `Provider` object
   * @throws NullPointerException if `algorithm` is `null`
   */
  public static Signature getInstance(String algorithm, Provider provider);

  /**
   * Returns the provider of this `Signature` object.
   * @return the provider of this `Signature` object
   */
  public Provider getProvider();

  /**
   * Initializes this object for verification.
   * @param publicKey the public key of the identity whose signature is going to be verified.
   * @throws InvalidKeyException if the key is invalid.
   */
  public void initVerify(PublicKey publicKey);

  /**
   * Initializes this object for verification, using the public key from the given certificate.
   * @param certificate the certificate of the identity whose signature is going to be verified.
   * @throws InvalidKeyException if the public key in the certificate is not encoded properly or does not include required parameter information or cannot be used for digital signature purposes.
   */
  public void initVerify(Certificate certificate);

  /**
   * Initialize this object for signing.
   * @param privateKey the private key of the identity whose signature is going to be generated.
   * @throws InvalidKeyException if the key is invalid.
   */
  public void initSign(PrivateKey privateKey);

  /**
   * Initialize this object for signing.
   * @param privateKey the private key of the identity whose signature is going to be generated
   * @param random the source of randomness for this `Signature` object
   * @throws InvalidKeyException if the key is invalid.
   */
  public void initSign(PrivateKey privateKey, SecureRandom random);

  /**
   * Returns the signature bytes of all the data updated.
   * @return the signature bytes of the signing operation's result.
   * @throws SignatureException if this `Signature` object is not initialized properly or if this signature algorithm is unable to process the input data provided.
   */
  public byte[] sign();

  /**
   * Finishes the signature operation and stores the resulting signature bytes in the provided buffer `outbuf`, starting at `offset`.
   * @param outbuf buffer for the signature result.
   * @param offset offset into `outbuf` where the signature is stored.
   * @param len number of bytes within `outbuf` allotted for the signature.
   * @return the number of bytes placed into `outbuf`.
   * @throws SignatureException if this `Signature` object is not initialized properly, if this signature algorithm is unable to process the input data provided, or if `len` is less than the actual signature length.
   * @throws IllegalArgumentException if `outbuf` is `null`, or `offset` or `len` is less than 0, or the sum of `offset` and `len` is greater than the length of `outbuf`.
   */
  public int sign(byte[] outbuf, int offset, int len);

  /**
   * Verifies the passed-in signature.
   * @param signature the signature bytes to be verified.
   * @return `true` if the signature was verified, `false` if not.
   * @throws SignatureException if this `Signature` object is not initialized properly, the passed-in signature is improperly encoded or of the wrong type, if this signature algorithm is unable to process the input data provided, etc.
   */
  public boolean verify(byte[] signature);

  /**
   * Verifies the passed-in signature in the specified array of bytes, starting at the specified offset.
   * @param signature the signature bytes to be verified.
   * @param offset the offset to start from in the array of bytes.
   * @param length the number of bytes to use, starting at offset.
   * @return `true` if the signature was verified, `false` if not.
   * @throws SignatureException if this `Signature` object is not initialized properly, the passed-in signature is improperly encoded or of the wrong type, if this signature algorithm is unable to process the input data provided, etc.
   * @throws IllegalArgumentException if the `signature` byte array is `null`, or the `offset` or `length` is less than 0, or the sum of the `offset` and `length` is greater than the length of the `signature` byte array.
   */
  public boolean verify(byte[] signature, int offset, int length);

  /**
   * Updates the data to be signed or verified by a byte.
   * @param b the byte to use for the update.
   * @throws SignatureException if this `Signature` object is not initialized properly.
   */
  public void update(byte b);

  /**
   * Updates the data to be signed or verified, using the specified array of bytes.
   * @param data the byte array to use for the update.
   * @throws SignatureException if this `Signature` object is not initialized properly.
   */
  public void update(byte[] data);

  /**
   * Updates the data to be signed or verified, using the specified array of bytes, starting at the specified offset.
   * @param data the array of bytes.
   * @param off the offset to start from in the array of bytes.
   * @param len the number of bytes to use, starting at offset.
   * @throws SignatureException if this `Signature` object is not initialized properly.
   * @throws IllegalArgumentException if `data` is `null`, or `off` or `len` is less than 0, or the sum of `off` and `len` is greater than the length of `data`.
   */
  public void update(byte[] data, int off, int len);

  /**
   * Updates the data to be signed or verified using the specified ByteBuffer.
   * @param data the ByteBuffer
   * @throws SignatureException if this `Signature` object is not initialized properly.
   */
  public void update(ByteBuffer data);

  /**
   * Returns the name of the algorithm for this `Signature` object.
   * @return the name of the algorithm for this `Signature` object.
   */
  public String getAlgorithm();

  /**
   * Returns a string representation of this `Signature` object, providing information that includes the state of the object and the name of the algorithm used.
   * @return a string representation of this `Signature` object.
   */
  public String toString();

  /**
   * Sets the specified algorithm parameter to the specified value.
   * @param param the string identifier of the parameter
   * @param value the parameter value
   * @throws InvalidParameterException if `param` is an invalid parameter for this `Signature` object, the parameter is already set and cannot be set again, a security exception occurs, and so on.
   */
  public void setParameter(String param, Object value);

  /**
   * Initializes this `Signature` object with the specified parameter values.
   * @param params the parameter values
   * @throws InvalidAlgorithmParameterException if the given parameter values are inappropriate for this `Signature` object
   */
  public void setParameter(AlgorithmParameterSpec params);

  /**
   * Returns the parameters used with this `Signature` object.
   * @return the parameters used with this `Signature` object, or `null`
   * @throws UnsupportedOperationException if the provider does not support this method
   */
  public AlgorithmParameters getParameters();

  /**
   * Gets the value of the specified algorithm parameter.
   * @param param the string name of the parameter.
   * @return the object that represents the parameter value, or `null` if there is none.
   * @throws InvalidParameterException if `param` is an invalid parameter for this engine, or another exception occurs while trying to get this parameter.
   */
  public Object getParameter(String param);

  /**
   * Returns a clone if the implementation is cloneable.
   * @return a clone if the implementation is cloneable.
   * @throws CloneNotSupportedException if this is called on an implementation that does not support `Cloneable`.
   */
  public Object clone();
}
