import java.net.Inet6Address;

/**
 * This class represents an Internet Protocol version 6 (IPv6) address.
 */
public class Inet6Address extends InetAddress {

  /**
   * Create an Inet6Address in the exact manner of `InetAddress#getByAddress(String,byte[])` except that the IPv6 scope_id is set to the value corresponding to the given interface for the address type specified in `addr`.
   * @param host the specified host
   * @param addr the raw IP address in network byte order
   * @param nif an interface this address must be associated with.
   * @return an Inet6Address object created from the raw IP address.
   * @throws UnknownHostException if IP address is of illegal length, or if the interface does not have a numeric scope_id assigned for the given address type.
   */
  public static Inet6Address getByAddress(String host, byte[] addr, NetworkInterface nif);

  /**
   * Create an Inet6Address in the exact manner of `InetAddress#getByAddress(String,byte[])` except that the IPv6 scope_id is set to the given numeric value.
   * @param host the specified host
   * @param addr the raw IP address in network byte order
   * @param scope_id the numeric scope_id for the address.
   * @return an Inet6Address object created from the raw IP address.
   * @throws UnknownHostException if IP address is of illegal length.
   */
  public static Inet6Address getByAddress(String host, byte[] addr, int scope_id);

  /**
   * Creates an `InetAddress` based on the provided `textual representation` of an IPv6 address.
   * @param ipv6AddressLiteral the textual representation of an IPv6 address.
   * @return an `InetAddress` object with no hostname set, and constructed from the provided IPv6 address literal.
   * @throws IllegalArgumentException if the `ipv6AddressLiteral` cannot be parsed as an IPv6 address literal.
   * @throws NullPointerException if the `ipv6AddressLiteral` is `null`.
   */
  public static InetAddress ofLiteral(String ipv6AddressLiteral);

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
   * Returns the raw IP address of this `InetAddress` object.
   * @return the raw IP address of this object.
   */
  public byte[] getAddress();

  /**
   * Returns the numeric scopeId, if this instance is associated with an interface.
   * @return the scopeId, or zero if not set.
   */
  public int getScopeId();

  /**
   * Returns the scoped interface, if this instance was created with a scoped interface.
   * @return the scoped interface, or null if not set.
   */
  public NetworkInterface getScopedInterface();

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
   * Utility routine to check if the InetAddress is an IPv4 compatible IPv6 address.
   * @return a `boolean` indicating if the InetAddress is an IPv4 compatible IPv6 address; or false if address is IPv4 address.
   */
  public boolean isIPv4CompatibleAddress();
}
