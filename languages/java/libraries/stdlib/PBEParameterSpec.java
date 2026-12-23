import javax.crypto.spec.PBEParameterSpec;

/**
 * This class specifies the set of parameters used with password-based encryption (PBE), as defined in the PKCS #5 standard.
 */
public class PBEParameterSpec extends AlgorithmParameterSpec {

  /**
   * Constructs a parameter set for password-based encryption as defined in the PKCS #5 standard.
   * @param salt the salt. The contents of `salt` are copied to protect against subsequent modification.
   * @param iterationCount the iteration count.
   * @throws NullPointerException if `salt` is null.
   */
  public PBEParameterSpec(byte[] salt, int iterationCount);

  /**
   * Constructs a parameter set for password-based encryption as defined in the PKCS #5 standard.
   * @param salt the salt. The contents of `salt` are copied to protect against subsequent modification.
   * @param iterationCount the iteration count.
   * @param paramSpec the cipher algorithm parameter specification, which may be null.
   * @throws NullPointerException if `salt` is null.
   */
  public PBEParameterSpec(byte[] salt, int iterationCount, AlgorithmParameterSpec paramSpec);

  /**
   * Returns the salt.
   * @return the salt. Returns a new array each time this method is called.
   */
  public byte[] getSalt();

  /**
   * Returns the iteration count.
   * @return the iteration count
   */
  public int getIterationCount();

  /**
   * Returns the cipher algorithm parameter specification.
   * @return the parameter specification, or null if none was set.
   */
  public AlgorithmParameterSpec getParameterSpec();
}
