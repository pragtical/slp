import java.security.Timestamp;

/**
 * This class encapsulates information about a signed timestamp.
 */
public class Timestamp extends Serializable {

  /**
   * Constructs a `Timestamp`.
   * @param timestamp is the timestamp's date and time. It must not be `null`.
   * @param signerCertPath is the TSA's certificate path. It must not be `null`.
   * @throws NullPointerException if timestamp or signerCertPath is `null`.
   */
  public Timestamp(Date timestamp, CertPath signerCertPath);

  /**
   * Returns the date and time when the `Timestamp` was generated.
   * @return The timestamp's date and time.
   */
  public Date getTimestamp();

  /**
   * Returns the certificate path for the Timestamping Authority.
   * @return The TSA's certificate path.
   */
  public CertPath getSignerCertPath();

  /**
   * Returns the hash code value for this `Timestamp`.
   * @return a hash code value for this `Timestamp`.
   */
  public int hashCode();

  /**
   * Tests for equality between the specified object and this `Timestamp`.
   * @param obj the object to test for equality with this `Timestamp`.
   * @return `true` if the timestamps are considered equal, `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a string describing this `Timestamp`.
   * @return A string comprising the date and time of the `Timestamp` and its signer's certificate.
   */
  public String toString();
}
