import javax.crypto.spec.HKDFParameterSpec;

/**
 * Parameters for the combined Extract, Expand, or Extract-then-Expand operations of the HMAC-based Key Derivation Function (HKDF).
 */
public interface HKDFParameterSpec extends AlgorithmParameterSpec {

  /**
   * Returns a `Builder` for building `Extract` and `ExtractThenExpand` objects.
   * @return a new `Builder`
   */
  public static Builder ofExtract();

  /**
   * Creates an `Expand` object.
   * @param prk the pseudorandom key (PRK); must not be `null`
   * @param info the optional context and application specific information (may be `null`); the byte array is cloned to prevent subsequent modification
   * @param length the length of the output keying material (must be greater than 0)
   * @return an `Expand` object
   * @throws NullPointerException if the `prk` argument is `null`
   * @throws IllegalArgumentException if `length` is not greater than 0
   */
  public static Expand expandOnly(SecretKey prk, byte[] info, int length);
}
