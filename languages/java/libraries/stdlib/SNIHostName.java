import javax.net.ssl.SNIHostName;

/**
 * Instances of this class represent a server name of type `host_name` in a Server Name Indication (SNI) extension.
 */
public class SNIHostName extends SNIServerName {

  /**
   * Creates an `SNIHostName` using the specified hostname.
   * @param hostname the hostname of this server name
   * @throws NullPointerException if `hostname` is `null`
   * @throws IllegalArgumentException if `hostname` is illegal
   */
  public SNIHostName(String hostname);

  /**
   * Creates an `SNIHostName` using the specified encoded value.
   * @param encoded the encoded hostname of this server name
   * @throws NullPointerException if `encoded` is `null`
   * @throws IllegalArgumentException if `encoded` is illegal
   */
  public SNIHostName(byte[] encoded);

  /**
   * Returns the `StandardCharsets#US_ASCII`-compliant hostname of this `SNIHostName` object.
   * @return the `StandardCharsets#US_ASCII`-compliant hostname of this `SNIHostName` object
   */
  public String getAsciiName();

  /**
   * Compares this server name to the specified object.
   * @param other the other server name object to compare with.
   * @return true if, and only if, the `other` is considered equal to this instance
   */
  public boolean equals(Object other);

  /**
   * Returns a hash code value for this `SNIHostName`.
   * @return a hash code value for this `SNIHostName`.
   */
  public int hashCode();

  /**
   * Returns a string representation of the object, including the DNS hostname in this `SNIHostName` object.
   * @return a string representation of the object.
   */
  public String toString();

  /**
   * Creates an `SNIMatcher` object for `SNIHostName`s.
   * @param regex the `regular expression pattern` representing the hostname(s) to match
   * @return a `SNIMatcher` object for `SNIHostName`s
   * @throws NullPointerException if `regex` is `null`
   * @throws PatternSyntaxException if the regular expression's syntax is invalid
   */
  public static SNIMatcher createSNIMatcher(String regex);
}
