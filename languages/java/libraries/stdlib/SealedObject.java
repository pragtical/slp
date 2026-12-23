import javax.crypto.SealedObject;

/**
 * This class enables a programmer to create an object and protect its confidentiality with a cryptographic algorithm.
 */
public class SealedObject extends Serializable {

  /**
   * Constructs a `SealedObject` from any `Serializable` object.
   * @param object the object to be sealed; can be `null`.
   * @param c the cipher used to seal the object.
   * @throws NullPointerException if the given cipher is `null`.
   * @throws IOException if an error occurs during serialization
   * @throws IllegalBlockSizeException if the given cipher is a block cipher, no padding has been requested, and the total input length (i.e., the length of the serialized object contents) is not a multiple of the cipher's block size
   */
  public SealedObject(Serializable object, Cipher c);

  /**
   * Returns the algorithm that was used to seal this object.
   * @return the algorithm that was used to seal this object.
   */
  public String getAlgorithm();

  /**
   * Retrieves the original (encapsulated) object.
   * @param key the key used to unseal the object.
   * @return the original object.
   * @throws IOException if an error occurs during de-serialization.
   * @throws ClassNotFoundException if an error occurs during de-serialization.
   * @throws NoSuchAlgorithmException if the algorithm to unseal the object is not available.
   * @throws InvalidKeyException if the given key cannot be used to unseal the object (e.g., it has the wrong algorithm).
   * @throws NullPointerException if `key` is null.
   */
  public Object getObject(Key key);

  /**
   * Retrieves the original (encapsulated) object.
   * @param c the cipher used to unseal the object
   * @return the original object.
   * @throws NullPointerException if the given cipher is `null`.
   * @throws IOException if an error occurs during de-serialization
   * @throws ClassNotFoundException if an error occurs during de-serialization
   * @throws IllegalBlockSizeException if the given cipher is a block cipher, no padding has been requested, and the total input length is not a multiple of the cipher's block size
   * @throws BadPaddingException if the given cipher has been initialized for decryption, and padding has been specified, but the input data does not have proper expected padding bytes
   */
  public Object getObject(Cipher c);

  /**
   * Retrieves the original (encapsulated) object.
   * @param key the key used to unseal the object.
   * @param provider the name of the provider of the algorithm to unseal the object.
   * @return the original object.
   * @throws IllegalArgumentException if the given provider is `null` or empty.
   * @throws IOException if an error occurs during de-serialization.
   * @throws ClassNotFoundException if an error occurs during de-serialization.
   * @throws NoSuchAlgorithmException if the algorithm to unseal the object is not available.
   * @throws NoSuchProviderException if the given provider is not configured.
   * @throws InvalidKeyException if the given key cannot be used to unseal the object (e.g., it has the wrong algorithm).
   * @throws NullPointerException if `key` is null.
   */
  public Object getObject(Key key, String provider);
}
