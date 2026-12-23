import java.security.CodeSource;

/**
 * This class extends the concept of a codebase to encapsulate not only the location (URL) but also the certificate chains that were used to verify signed code originating from that location.
 */
public class CodeSource extends Serializable {

  /**
   * Constructs a `CodeSource` and associates it with the specified location and set of certificates.
   * @param url the location (URL). It may be `null`.
   * @param certs the certificate(s). It may be `null`. The contents of the array are copied to protect against subsequent modification.
   */
  public CodeSource(URL url, Certificate[] certs);

  /**
   * Constructs a `CodeSource` and associates it with the specified location and set of code signers.
   * @param url the location (URL). It may be `null`.
   * @param signers the code signers. It may be `null`. The contents of the array are copied to protect against subsequent modification.
   */
  public CodeSource(URL url, CodeSigner[] signers);

  /**
   * Returns the hash code value for this object.
   */
  public int hashCode();

  /**
   * Tests for equality between the specified object and this object.
   * @param obj the object to test for equality with this object.
   * @return `true` if the objects are considered equal, `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns the location associated with this `CodeSource`.
   * @return the location (URL), or `null` if no URL was supplied during construction.
   */
  public URL getLocation();

  /**
   * Returns the certificates associated with this `CodeSource`.
   * @return a copy of the certificate array, or `null` if there is none.
   */
  public Certificate[] getCertificates();

  /**
   * Returns the code signers associated with this `CodeSource`.
   * @return a copy of the code signer array, or `null` if there is none.
   */
  public CodeSigner[] getCodeSigners();

  /**
   * Returns true if this `CodeSource` object "implies" the specified `CodeSource`.
   * @param codesource `CodeSource` to compare against.
   * @return `true` if the specified codesource is implied by this codesource, `false` if not.
   */
  public boolean implies(CodeSource codesource);

  /**
   * Returns a string describing this `CodeSource`, telling its URL and certificates.
   * @return information about this `CodeSource`.
   */
  public String toString();
}
