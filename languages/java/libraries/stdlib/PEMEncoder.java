import java.security.PEMEncoder;

/**
 * `PEMEncoder` implements an encoder for Privacy-Enhanced Mail (PEM) data.
 */
public class PEMEncoder {

  /**
   * Returns an instance of `PEMEncoder`.
   * @return a `PEMEncoder`
   */
  public static PEMEncoder of();

  /**
   * Encodes the specified `BinaryEncodable` and returns a PEM-encoded string.
   * @param be the `BinaryEncodable` to encode
   * @return a `String` containing the PEM-encoded data
   * @throws IllegalArgumentException if `be` has no encoding, is an unsupported class, or cannot be used with encryption
   * @throws NullPointerException if `be` is `null`
   * @throws CryptoException if an error occurs during encryption
   */
  public String encodeToString(BinaryEncodable be);

  /**
   * Encodes the specified `BinaryEncodable` and returns a PEM-encoded byte array.
   * @param be the `BinaryEncodable` to encode
   * @return a PEM-encoded byte array
   * @throws IllegalArgumentException if `be` has no encoding, is an unsupported class, or cannot be used with encryption
   * @throws NullPointerException if `be` is `null`
   * @throws CryptoException if an error occurs during encryption
   */
  public byte[] encode(BinaryEncodable be);

  /**
   * Returns a copy of this `PEMEncoder` configured to encrypt and encode using the specified password and the default encryption algorithm.
   * @param password the encryption password. The array is cloned and stored in the new instance.
   * @return a new `PEMEncoder` instance configured for encryption
   * @throws NullPointerException if `password` is `null`
   * @throws CryptoException if generating the encryption key fails
   */
  public PEMEncoder withEncryption(char[] password);
}
