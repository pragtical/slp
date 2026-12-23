import java.net.spi.InetAddressResolver;

/**
 * This interface defines operations for looking up host names and IP addresses.
 */
public interface InetAddressResolver {

  /**
   * Given the name of a host, returns a stream of IP addresses of the requested address family associated with a provided hostname.
   * @param host the specified hostname
   * @param lookupPolicy the address lookup policy
   * @return a stream of IP addresses for the requested host
   * @throws NullPointerException if either parameter is `null`
   * @throws UnknownHostException if no IP address for the `host` could be found
   */
  public Stream<InetAddress> lookupByName(String host, LookupPolicy lookupPolicy);

  /**
   * Lookup the host name corresponding to the raw IP address provided.
   * @param addr byte array representing a raw IP address
   * @return `String` representing the host name mapping
   * @throws UnknownHostException if no host name is found for the specified IP address
   * @throws IllegalArgumentException if the length of the provided byte array doesn't correspond to a valid IP address length
   * @throws NullPointerException if addr is `null`
   */
  public String lookupByAddress(byte[] addr);
}
