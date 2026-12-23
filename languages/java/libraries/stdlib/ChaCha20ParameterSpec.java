import javax.crypto.spec.ChaCha20ParameterSpec;

/**
 * This class specifies the parameters used with the ChaCha20 algorithm.
 */
public class ChaCha20ParameterSpec extends AlgorithmParameterSpec {

  /**
   * Constructs a parameter set for ChaCha20 from the given nonce and counter.
   * @param nonce a 12-byte nonce value
   * @param counter the initial counter value
   * @throws NullPointerException if `nonce` is `null`
   * @throws IllegalArgumentException if `nonce` is not 12 bytes in length
   */
  public ChaCha20ParameterSpec(byte[] nonce, int counter);

  /**
   * Returns the nonce value.
   * @return the nonce value. This method returns a new array each time this method is called.
   */
  public byte[] getNonce();

  /**
   * Returns the configured counter value.
   * @return the counter value
   */
  public int getCounter();
}
