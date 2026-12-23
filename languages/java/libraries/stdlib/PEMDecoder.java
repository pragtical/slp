import java.security.PEMDecoder;

/**
 * `PEMDecoder` implements a decoder for Privacy-Enhanced Mail (PEM) data.
 */
public class PEMDecoder {

  /**
   * Returns the default `PEMDecoder` instance.
   * @return the default `PEMDecoder`
   */
  public static PEMDecoder of();

  /**
   * Decodes and returns a `BinaryEncodable` from the given `String`.
   * @param str a `String` containing PEM data
   * @return a `BinaryEncodable`
   * @throws IllegalArgumentException if decoding fails or no PEM data is found
   * @throws NullPointerException if `str` is `null`
   * @throws CryptoException if an error occurs during decryption
   */
  public BinaryEncodable decode(String str);

  /**
   * Decodes and returns a `BinaryEncodable` from the given `InputStream`.
   * @param is `InputStream` containing PEM data
   * @return a `BinaryEncodable`
   * @throws IOException if an I/O error occurs or PEM syntax is invalid
   * @throws EOFException if no PEM data is found or the stream ends unexpectedly
   * @throws IllegalArgumentException if decoding fails
   * @throws NullPointerException if `InputStream` is `null`
   * @throws CryptoException if an error occurs during decryption
   */
  public BinaryEncodable decode(InputStream is);

  /**
   * Decodes and returns a `BinaryEncodable` of the specified class from the given PEM string.
   * @param str the `String` containing PEM data
   * @param tClass the returned object class that extends or implements `BinaryEncodable`
   * @return a `BinaryEncodable` specified by `tClass`
   * @throws IllegalArgumentException on error in decoding or no PEM data found
   * @throws ClassCastException if `tClass` does not represent the PEM type
   * @throws NullPointerException if any input values are `null`
   * @throws CryptoException if an error occurs during decryption
   */
  public S decode(String str, Class<S> tClass);

  /**
   * Decodes and returns a `BinaryEncodable` of the specified class from the given `InputStream`.
   * @param is an `InputStream` containing PEM data
   * @param tClass the returned object class that extends or implements `BinaryEncodable`
   * @return a `BinaryEncodable` of type `tClass`
   * @throws IOException if an I/O error occurs or PEM syntax is invalid
   * @throws EOFException if no PEM data is found or the stream ends unexpectedly
   * @throws IllegalArgumentException if decoding fails
   * @throws ClassCastException if `tClass` does not represent the PEM type
   * @throws NullPointerException if any input values are `null`
   * @throws CryptoException if an error occurs during decryption
   */
  public S decode(InputStream is, Class<S> tClass);

  /**
   * Returns a copy of this `PEMDecoder` instance that uses `KeyFactory` and `CertificateFactory` implementations from the specified `Provider` to produce cryptographic objects.
   * @param provider the factory `Provider`
   * @return a new `PEMDecoder` instance configured with the `Provider`
   * @throws NullPointerException if `provider` is `null`
   */
  public PEMDecoder withFactoriesOf(Provider provider);

  /**
   * Returns a copy of this `PEMDecoder` that decodes and decrypts encrypted private keys using the specified password.
   * @param password the password to decrypt the encrypted PEM data. This array is cloned and stored in the new instance.
   * @return a new `PEMDecoder` instance configured for decryption
   * @throws NullPointerException if `password` is `null`
   */
  public PEMDecoder withDecryption(char[] password);
}
