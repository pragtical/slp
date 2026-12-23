import java.net.Inet4Address;

/**
 * This class represents an Internet Protocol version 4 (IPv4) address.
 */
public class Inet4Address extends InetAddress {

  /**
   * Creates an `Inet4Address` based on the provided `textual representation` of an IPv4 address.
   * @param ipv4AddressLiteral the textual representation of an IPv4 address.
   * @return an `Inet4Address` object with no hostname set, and constructed from the provided IPv4 address literal.
   * @throws IllegalArgumentException if the `ipv4AddressLiteral` cannot be parsed as an IPv4 address literal.
   * @throws NullPointerException if the `ipv4AddressLiteral` is `null`.
   */
  public static Inet4Address ofLiteral(String ipv4AddressLiteral);

  /**
   * Creates an `Inet4Address` based on the provided {@linkplain Inet4Address##format-posix textual representation of an IPv4 address in POSIX `inet_addr` compatible form}.
   * @param posixIPAddressLiteral a textual representation of an IPv4 address.
   * @return an `Inet4Address` object with no hostname set, and constructed from the provided IPv4 address literal.
   * @throws IllegalArgumentException if the `posixIPAddressLiteral` cannot be parsed as an IPv4 address literal.
   * @throws NullPointerException if the `posixIPAddressLiteral` is `null`.
   */
  public static Inet4Address ofPosixLiteral(String posixIPAddressLiteral);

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
   * Returns the IP address string in textual presentation form.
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
}
