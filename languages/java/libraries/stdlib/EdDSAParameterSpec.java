import java.security.spec.EdDSAParameterSpec;

/**
 * A class used to specify EdDSA signature and verification parameters.
 */
public class EdDSAParameterSpec extends AlgorithmParameterSpec {

  /**
   * Construct an `EdDSAParameterSpec` by specifying whether the prehash mode is used.
   * @param prehash whether the prehash mode is specified.
   */
  public EdDSAParameterSpec(boolean prehash);

  /**
   * Construct an `EdDSAParameterSpec` by specifying a context and whether the prehash mode is used.
   * @param prehash whether the prehash mode is specified.
   * @param context the context is copied and bound to the signature.
   * @throws NullPointerException if context is null.
   * @throws InvalidParameterException if context length is greater than 255.
   */
  public EdDSAParameterSpec(boolean prehash, byte[] context);

  /**
   * Get whether the prehash mode is specified.
   * @return whether the prehash mode is specified.
   */
  public boolean isPrehash();

  /**
   * Get the context that the signature will use.
   * @return `Optional` contains a copy of the context or empty if context is null.
   */
  public Optional<byte[]> getContext();
}
