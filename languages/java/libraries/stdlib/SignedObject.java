import java.security.SignedObject;

/**
 * `SignedObject` is a class for the purpose of creating authentic runtime objects whose integrity cannot be compromised without being detected.
 */
public class SignedObject extends Serializable {

  /**
   * Constructs a `SignedObject` from any Serializable object.
   * @param object the object to be signed.
   * @param signingKey the private key for signing.
   * @param signingEngine the signature signing engine.
   * @throws IOException if an error occurs during serialization
   * @throws InvalidKeyException if the key is invalid.
   * @throws SignatureException if signing fails.
   */
  public SignedObject(Serializable object, PrivateKey signingKey, Signature signingEngine);

  /**
   * Retrieves the encapsulated object.
   * @return the encapsulated object.
   * @throws IOException if an error occurs during de-serialization
   * @throws ClassNotFoundException if an error occurs during de-serialization
   */
  public Object getObject();

  /**
   * Retrieves the signature on the signed object, in the form of a byte array.
   * @return the signature. Returns a new array each time this method is called.
   */
  public byte[] getSignature();

  /**
   * Retrieves the name of the signature algorithm.
   * @return the signature algorithm name.
   */
  public String getAlgorithm();

  /**
   * Verifies that the signature in this `SignedObject` is the valid signature for the object stored inside, with the given verification key, using the designated verification engine.
   * @param verificationKey the public key for verification.
   * @param verificationEngine the signature verification engine.
   * @throws SignatureException if signature verification failed (an exception prevented the signature verification engine from completing normally).
   * @throws InvalidKeyException if the verification key is invalid.
   * @return `true` if the signature is valid, `false` otherwise
   */
  public boolean verify(PublicKey verificationKey, Signature verificationEngine);
}
