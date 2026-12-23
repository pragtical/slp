import javax.net.ssl.SNIMatcher;

/**
 * Instances of this class represent a matcher that performs match operations on an `SNIServerName` instance.
 */
public class SNIMatcher {

  /**
   * Returns the server name type of this `SNIMatcher` object.
   * @return the server name type of this `SNIMatcher` object.
   */
  public int getType();

  /**
   * Attempts to match the given `SNIServerName`.
   * @param serverName the `SNIServerName` instance on which this matcher performs match operations
   * @return `true` if, and only if, the matcher matches the given `serverName`
   * @throws NullPointerException if `serverName` is `null`
   * @throws IllegalArgumentException if `serverName` is not of the given server name type of this matcher
   */
  public boolean matches(SNIServerName serverName);
}
