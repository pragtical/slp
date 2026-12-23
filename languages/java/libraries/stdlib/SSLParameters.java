import javax.net.ssl.SSLParameters;

/**
 * Encapsulates parameters for an SSL/TLS/DTLS connection.
 */
public class SSLParameters {

  /**
   * Constructs SSLParameters.
   */
  public SSLParameters();

  /**
   * Constructs SSLParameters from the specified array of ciphersuites.
   * @param cipherSuites the array of ciphersuites (or null)
   */
  public SSLParameters(String[] cipherSuites);

  /**
   * Constructs SSLParameters from the specified array of ciphersuites and protocols.
   * @param cipherSuites the array of ciphersuites (or null)
   * @param protocols the array of protocols (or null)
   */
  public SSLParameters(String[] cipherSuites, String[] protocols);

  /**
   * Returns a copy of the array of ciphersuites or null if none have been set.
   * @return a copy of the array of ciphersuites or null if none have been set.
   */
  public String[] getCipherSuites();

  /**
   * Sets the array of ciphersuites.
   */
  public void setCipherSuites(String[] cipherSuites);

  /**
   * Returns a copy of the array of protocols or null if none have been set.
   * @return a copy of the array of protocols or null if none have been set.
   */
  public String[] getProtocols();

  /**
   * Sets the array of protocols.
   * @param protocols the array of protocols (or null)
   */
  public void setProtocols(String[] protocols);

  /**
   * Returns whether client authentication should be requested.
   * @return whether client authentication should be requested.
   */
  public boolean getWantClientAuth();

  /**
   * Sets whether client authentication should be requested.
   * @param wantClientAuth whether client authentication should be requested
   */
  public void setWantClientAuth(boolean wantClientAuth);

  /**
   * Returns whether client authentication should be required.
   * @return whether client authentication should be required.
   */
  public boolean getNeedClientAuth();

  /**
   * Sets whether client authentication should be required.
   * @param needClientAuth whether client authentication should be required
   */
  public void setNeedClientAuth(boolean needClientAuth);

  /**
   * Returns the cryptographic algorithm constraints.
   * @return the cryptographic algorithm constraints, or null if the constraints have not been set
   */
  public AlgorithmConstraints getAlgorithmConstraints();

  /**
   * Sets the cryptographic algorithm constraints, which will be used in addition to any configured by the runtime environment.
   * @param constraints the algorithm constraints (or null)
   */
  public void setAlgorithmConstraints(AlgorithmConstraints constraints);

  /**
   * Gets the endpoint identification algorithm.
   * @return the endpoint identification algorithm, or null if none has been set.
   */
  public String getEndpointIdentificationAlgorithm();

  /**
   * Sets the endpoint identification algorithm.
   * @param algorithm The standard string name of the endpoint identification algorithm (or null). See the Java Security Standard Algorithm Names document for information about standard algorithm names.
   */
  public void setEndpointIdentificationAlgorithm(String algorithm);

  /**
   * Sets the desired `SNIServerName`s of the Server Name Indication (SNI) parameter.
   * @param serverNames the list of desired `SNIServerName`s (or null)
   * @throws NullPointerException if the `serverNames` contains `null` element
   * @throws IllegalArgumentException if the `serverNames` contains more than one name of the same name type
   */
  public void setServerNames(List<SNIServerName> serverNames);

  /**
   * Returns a `List` containing all `SNIServerName`s of the Server Name Indication (SNI) parameter, or null if none has been set.
   * @return null or an immutable list of non-null `SNIServerName`s
   */
  public List<SNIServerName> getServerNames();

  /**
   * Sets the `SNIMatcher`s of the Server Name Indication (SNI) parameter.
   * @param matchers the collection of `SNIMatcher`s (or null)
   * @throws NullPointerException if the `matchers` contains `null` element
   * @throws IllegalArgumentException if the `matchers` contains more than one name of the same name type
   */
  public void setSNIMatchers(Collection<SNIMatcher> matchers);

  /**
   * Returns a `Collection` containing all `SNIMatcher`s of the Server Name Indication (SNI) parameter, or null if none has been set.
   * @return null or an immutable collection of non-null `SNIMatcher`s
   */
  public Collection<SNIMatcher> getSNIMatchers();

  /**
   * Sets whether the local cipher suites preference should be honored.
   * @param honorOrder whether local cipher suites order in `#getCipherSuites` should be honored during SSL/TLS/DTLS handshaking.
   */
  public void setUseCipherSuitesOrder(boolean honorOrder);

  /**
   * Returns whether the local cipher suites preference should be honored.
   * @return whether local cipher suites order in `#getCipherSuites` should be honored during SSL/TLS/DTLS handshaking.
   */
  public boolean getUseCipherSuitesOrder();

  /**
   * Sets whether DTLS handshake retransmissions should be enabled.
   * @param enableRetransmissions `true` indicates that DTLS handshake retransmissions should be enabled; `false` indicates that DTLS handshake retransmissions should be disabled
   */
  public void setEnableRetransmissions(boolean enableRetransmissions);

  /**
   * Returns whether DTLS handshake retransmissions should be enabled.
   * @return true, if DTLS handshake retransmissions should be enabled
   */
  public boolean getEnableRetransmissions();

  /**
   * Sets the maximum expected network packet size in bytes for SSL/TLS/DTLS records.
   * @param maximumPacketSize the maximum expected network packet size in bytes, or `0` to use the implicit size that is automatically specified by the underlying implementation.
   * @throws IllegalArgumentException if `maximumPacketSize` is negative.
   */
  public void setMaximumPacketSize(int maximumPacketSize);

  /**
   * Returns the maximum expected network packet size in bytes for SSL/TLS/DTLS records.
   * @return the maximum expected network packet size, or `0` if use the implicit size that is automatically specified by the underlying implementation and this object has not been populated by any connection.
   */
  public int getMaximumPacketSize();

  /**
   * Returns a prioritized array of application-layer protocol names that can be negotiated over the SSL/TLS/DTLS protocols.
   * @return a non-null, possibly zero-length array of application protocol `String`s. The array is ordered based on protocol preference, with the first entry being the most preferred.
   */
  public String[] getApplicationProtocols();

  /**
   * Sets the prioritized array of application-layer protocol names that can be negotiated over the SSL/TLS/DTLS protocols.
   * @param protocols an ordered array of application protocols, with `protocols[0]` being the most preferred. If the array is empty (zero-length), protocol indications will not be used.
   * @throws IllegalArgumentException if protocols is null, or if any element in a non-empty array is null or an empty (zero-length) string
   */
  public void setApplicationProtocols(String[] protocols);

  /**
   * Returns a prioritized array of signature scheme names that can be used over the SSL/TLS/DTLS protocols.
   */
  public String[] getSignatureSchemes();

  /**
   * Sets the prioritized array of signature scheme names that can be used over the SSL/TLS/DTLS protocols.
   * @throws IllegalArgumentException if any element in the `signatureSchemes` array is `null` or `blank`.
   */
  public void setSignatureSchemes(String[] signatureSchemes);

  /**
   * Returns a prioritized array of key exchange named groups names that can be used over the SSL/TLS/DTLS protocols.
   */
  public String[] getNamedGroups();

  /**
   * Sets the prioritized array of key exchange named groups names that can be used over the SSL/TLS/DTLS protocols.
   * @throws IllegalArgumentException if any element in the `namedGroups` array is a duplicate, `null` or `blank`.
   */
  public void setNamedGroups(String[] namedGroups);
}
