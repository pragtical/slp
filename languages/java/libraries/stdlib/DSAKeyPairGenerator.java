import java.security.interfaces.DSAKeyPairGenerator;

/**
 * An interface to an object capable of generating DSA key pairs.
 */
public interface DSAKeyPairGenerator {

  /**
   * Initializes the key pair generator using the DSA family parameters (p,q and g) and an optional SecureRandom bit source.
   * @param params the parameters to use to generate the keys.
   * @param random the random bit source to use to generate key bits; can be null.
   * @throws InvalidParameterException if the `params` value is invalid, null, or unsupported.
   */
  public void initialize(DSAParams params, SecureRandom random);

  /**
   * Initializes the key pair generator for a given modulus length (instead of parameters), and an optional SecureRandom bit source.
   * @param modlen the modulus length in bits. Valid values are any multiple of 64 between 512 and 1024, inclusive, 2048, and 3072.
   * @param genParams whether to generate new parameters for the modulus length requested.
   * @param random the random bit source to use to generate key bits; can be null.
   * @throws InvalidParameterException if `modlen` is invalid, or unsupported, or if `genParams` is false and there are no precomputed parameters for the requested modulus length.
   */
  public void initialize(int modlen, boolean genParams, SecureRandom random);
}
