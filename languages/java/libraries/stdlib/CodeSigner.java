import java.security.CodeSigner;

/**
 * This class encapsulates information about a code signer.
 */
public class CodeSigner extends Serializable {

  /**
   * Constructs a `CodeSigner` object.
   * @param signerCertPath The signer's certificate path. It must not be `null`.
   * @param timestamp A signature timestamp. If `null` then no timestamp was generated for the signature.
   * @throws NullPointerException if `signerCertPath` is `null`.
   */
  public CodeSigner(CertPath signerCertPath, Timestamp timestamp);

  /**
   * Returns the signer's certificate path.
   * @return A certificate path.
   */
  public CertPath getSignerCertPath();

  /**
   * Returns the signature timestamp.
   * @return The timestamp or `null` if none is present.
   */
  public Timestamp getTimestamp();

  /**
   * Returns the hash code value for this code signer.
   */
  public int hashCode();

  /**
   * Tests for equality between the specified object and this code signer.
   * @param obj the object to test for equality with this object.
   * @return `true` if the objects are considered equal, `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a string describing this code signer.
   * @return A string comprising the signer's certificate and a timestamp, if present.
   */
  public String toString();
}
