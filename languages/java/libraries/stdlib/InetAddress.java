import java.net.InetAddress;

/**
 * This class represents an Internet Protocol (IP) address.
 */
public class InetAddress extends Serializable {

  /**
   * Utility routine to check if the InetAddress is an IP multicast address.
   * @return a `boolean` indicating if the InetAddress is an IP multicast address
   */
  public boolean isMulticastAddress();

  /**
   * Utility routine to check if the InetAddress is a wildcard address.
   * @return a `boolean` indicating if the InetAddress is a wildcard address.
   */
  public boolean isAnyLocalAddress();

  /**
   * Utility routine to check if the InetAddress is a loopback address.
   * @return a `boolean` indicating if the InetAddress is a loopback address; or false otherwise.
   */
  public boolean isLoopbackAddress();

  /**
   * Utility routine to check if the InetAddress is a link local address.
   * @return a `boolean` indicating if the InetAddress is a link local address; or false if address is not a link local unicast address.
   */
  public boolean isLinkLocalAddress();

  /**
   * Utility routine to check if the InetAddress is a site local address.
   * @return a `boolean` indicating if the InetAddress is a site local address; or false if address is not a site local unicast address.
   */
  public boolean isSiteLocalAddress();

  /**
   * Utility routine to check if the multicast address has global scope.
   * @return a `boolean` indicating if the address has is a multicast address of global scope, false if it is not of global scope or it is not a multicast address
   */
  public boolean isMCGlobal();

  /**
   * Utility routine to check if the multicast address has node scope.
   * @return a `boolean` indicating if the address has is a multicast address of node-local scope, false if it is not of node-local scope or it is not a multicast address
   */
  public boolean isMCNodeLocal();

  /**
   * Utility routine to check if the multicast address has link scope.
   * @return a `boolean` indicating if the address has is a multicast address of link-local scope, false if it is not of link-local scope or it is not a multicast address
   */
  public boolean isMCLinkLocal();

  /**
   * Utility routine to check if the multicast address has site scope.
   * @return a `boolean` indicating if the address has is a multicast address of site-local scope, false if it is not of site-local scope or it is not a multicast address
   */
  public boolean isMCSiteLocal();

  /**
   * Utility routine to check if the multicast address has organization scope.
   * @return a `boolean` indicating if the address has is a multicast address of organization-local scope, false if it is not of organization-local scope or it is not a multicast address
   */
  public boolean isMCOrgLocal();

  /**
   * Test whether that address is reachable.
   * @param timeout the time, in milliseconds, before the call aborts
   * @return a `boolean` indicating if the address is reachable.
   * @throws IOException if a network error occurs
   * @throws IllegalArgumentException if `timeout` is negative.
   */
  public boolean isReachable(int timeout);

  /**
   * Test whether that address is reachable.
   * @param netif the NetworkInterface through which the test will be done, or null for any interface
   * @param ttl the maximum numbers of hops to try or 0 for the default
   * @param timeout the time, in milliseconds, before the call aborts
   * @throws IllegalArgumentException if either `timeout` or `ttl` are negative.
   * @return a `boolean` indicating if the address is reachable.
   * @throws IOException if a network error occurs
   */
  public boolean isReachable(NetworkInterface netif, int ttl, int timeout);

  /**
   * Gets the host name for this IP address.
   * @return the host name for this IP address
   */
  public String getHostName();

  /**
   * Gets the fully qualified domain name for this `IP address` using the system-wide `resolver`.
   * @return the fully qualified domain name for this IP address. If the system-wide resolver wasn't able to determine the fully qualified domain name for the IP address, the textual representation of the IP address is returned instead.
   */
  public String getCanonicalHostName();

  /**
   * Returns the raw IP address of this `InetAddress` object.
   * @return the raw IP address of this object.
   */
  public byte[] getAddress();

  /**
   * Returns the IP address string in textual presentation.
   * @return the raw IP address in a string format.
   */
  public String getHostAddress();

  /**
   * Returns a hashcode for this IP address.
   * @return a hash code value for this IP address.
   */
  public int hashCode();

  /**
   * Compares this object against the specified object.
   * @param obj the object to compare against.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Converts this IP address to a `String`.
   * @return a string representation of this IP address.
   */
  public String toString();

  /**
   * Creates an InetAddress based on the provided host name and IP address.
   * @param host the specified host
   * @param addr the raw IP address in network byte order
   * @return an InetAddress object created from the raw IP address.
   * @throws UnknownHostException if IP address is of illegal length
   */
  public static InetAddress getByAddress(String host, byte[] addr);

  /**
   * Determines the IP address of a host, given the host's name.
   * @param host the specified host, or `null`.
   * @return an IP address for the given host name.
   * @throws UnknownHostException if no IP address for the `host` could be found, or if a scope_id was specified for a global IPv6 address.
   */
  public static InetAddress getByName(String host);

  /**
   * Given the name of a host, returns an array of its IP addresses, based on the system-wide `resolver`.
   * @param host the name of the host, or `null`.
   * @return an array of all the IP addresses for a given host name.
   * @throws UnknownHostException if no IP address for the `host` could be found, or if a scope_id was specified for a global IPv6 address.
   */
  public static InetAddress[] getAllByName(String host);

  /**
   * Returns the loopback address.
   * @return the InetAddress loopback instance.
   */
  public static InetAddress getLoopbackAddress();

  /**
   * Creates an `InetAddress` based on the provided `textual representation` of an IP address.
   * @param ipAddressLiteral the textual representation of an IP address.
   * @return an `InetAddress` object with no hostname set, and constructed from the provided IP address literal.
   * @throws IllegalArgumentException if the `ipAddressLiteral` cannot be parsed as an IPv4 or IPv6 address literal.
   * @throws NullPointerException if the `ipAddressLiteral` is `null`.
   */
  public static InetAddress ofLiteral(String ipAddressLiteral);

  /**
   * Returns an `InetAddress` object given the raw IP address .
   * @param addr the raw IP address in network byte order
   * @return an InetAddress object created from the raw IP address.
   * @throws UnknownHostException if IP address is of illegal length
   */
  public static InetAddress getByAddress(byte[] addr);

  /**
   * Returns the address of the local host.
   * @return the address of the local host.
   * @throws UnknownHostException if the local host name could not be resolved into an address.
   */
  public static InetAddress getLocalHost();
}
