import javax.net.ssl.ExtendedSSLSession;

/**
 * Extends the `SSLSession` interface to support additional session attributes.
 */
public class ExtendedSSLSession extends SSLSession {

  /**
   * Obtains an array of supported signature algorithms that the local side is willing to use.
   * @return An array of supported signature algorithms, in descending order of preference. The return value is an empty array if no signature algorithm is supported.
   */
  public String[] getLocalSupportedSignatureAlgorithms();

  /**
   * Obtains an array of supported signature algorithms that the peer is able to use.
   * @return An array of supported signature algorithms, in descending order of preference. The return value is an empty array if the peer has not sent the supported signature algorithms.
   */
  public String[] getPeerSupportedSignatureAlgorithms();

  /**
   * Obtains a `List` containing all `SNIServerName`s of the requested Server Name Indication (SNI) extension.
   * @return a non-null immutable list of `SNIServerName`s of the requested server name indications. The returned list may be empty if no server name indications were requested.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation
   */
  public List<SNIServerName> getRequestedServerNames();

  /**
   * Returns a `List` containing DER-encoded OCSP responses (using the ASN.1 type OCSPResponse defined in RFC 6960) for the client to verify status of the server's certificate during handshaking.
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation
   */
  public List<byte[]> getStatusResponses();

  /**
   * Generates Exported Keying Material (EKM) calculated according to the algorithms defined in RFCs 5705/8446.
   * @param keyAlg the algorithm of the resultant `SecretKey` object. See the SecretKey Algorithms section in the Java Security Standard Algorithm Names Specification for information about standard secret key algorithm names.
   * @param label the label bytes used in the EKM calculation. `label` will be converted to a `byte[]` before the operation begins.
   * @param context the context bytes used in the EKM calculation, or null
   * @param length the number of bytes of EKM material needed
   * @throws SSLKeyException if the key cannot be generated
   * @throws IllegalArgumentException if `keyAlg` is empty, `length` is non-positive, or if the `label` or `context` length can not be accommodated
   * @throws NullPointerException if `keyAlg` or `label` is null
   * @throws IllegalStateException if this session does not have the necessary key generation material (for example, a session under construction during handshaking)
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation
   * @return a `SecretKey` that contains `length` bytes of the EKM material
   */
  public SecretKey exportKeyingMaterialKey(String keyAlg, String label, byte[] context, int length);

  /**
   * Generates Exported Keying Material (EKM) calculated according to the algorithms defined in RFCs 5705/8446.
   * @param label the label bytes used in the EKM calculation. `label` will be converted to a `byte[]` before the operation begins.
   * @param context the context bytes used in the EKM calculation, or null
   * @param length the number of bytes of EKM material needed
   * @throws SSLKeyException if the key cannot be generated
   * @throws IllegalArgumentException if `length` is non-positive, or if the `label` or `context` length can not be accommodated
   * @throws NullPointerException if `label` is null
   * @throws IllegalStateException if this session does not have the necessary key generation material (for example, a session under construction during handshaking)
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation, or if the derived keying material is not extractable
   * @return a byte array of size `length` that contains the EKM material
   */
  public byte[] exportKeyingMaterialData(String label, byte[] context, int length);
}
