import javax.crypto.KEMSpi;

/**
 * This class defines the Service Provider Interface (SPI) for the `KEM` class.
 */
public interface KEMSpi {

  /**
   * Creates a KEM encapsulator on the KEM sender side.
   * @param publicKey the receiver's public key, must not be `null`
   * @param spec the optional parameter, can be `null`
   * @param secureRandom the source of randomness for encapsulation. If `null`, the implementation must provide a default one.
   * @return the encapsulator for this key
   * @throws InvalidAlgorithmParameterException if `spec` is invalid or one is required but `spec` is `null`
   * @throws InvalidKeyException if `publicKey` is `null` or invalid
   */
  public EncapsulatorSpi engineNewEncapsulator(PublicKey publicKey, AlgorithmParameterSpec spec, SecureRandom secureRandom);

  /**
   * Creates a KEM decapsulator on the KEM receiver side.
   * @param privateKey the receiver's private key, must not be `null`
   * @param spec the optional parameter, can be `null`
   * @return the decapsulator for this key
   * @throws InvalidAlgorithmParameterException if `spec` is invalid or one is required but `spec` is `null`
   * @throws InvalidKeyException if `privateKey` is `null` or invalid
   */
  public DecapsulatorSpi engineNewDecapsulator(PrivateKey privateKey, AlgorithmParameterSpec spec);
}
