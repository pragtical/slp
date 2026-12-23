import java.net.InetSocketAddress;

/**
 * This class implements an IP Socket Address (IP address + port number) It can also be a pair (hostname + port number), in which case an attempt will be made to resolve the hostname.
 */
public class InetSocketAddress extends SocketAddress {

  /**
   * Creates a socket address where the IP address is the wildcard address and the port number a specified value.
   * @param port The port number
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values.
   */
  public InetSocketAddress(int port);

  /**
   * Creates a socket address from an IP address and a port number.
   * @param addr The IP address
   * @param port The port number
   * @throws IllegalArgumentException if the port parameter is outside the specified range of valid port values.
   */
  public InetSocketAddress(InetAddress addr, int port);

  /**
   * Creates a socket address from a hostname and a port number.
   * @param hostname the Host name
   * @param port The port number
   * @throws IllegalArgumentException if the port parameter is outside the range of valid port values, or if the hostname parameter is `null`.
   */
  public InetSocketAddress(String hostname, int port);

  /**
   * Creates an unresolved socket address from a hostname and a port number.
   * @param host the Host name
   * @param port The port number
   * @throws IllegalArgumentException if the port parameter is outside the range of valid port values, or if the hostname parameter is `null`.
   * @return an `InetSocketAddress` representing the unresolved socket address
   */
  public static InetSocketAddress createUnresolved(String host, int port);

  /**
   * Gets the port number.
   * @return the port number.
   */
  public int getPort();

  /**
   * Gets the `InetAddress`.
   * @return the InetAddress or `null` if it is unresolved.
   */
  public InetAddress getAddress();

  /**
   * Gets the `hostname`.
   * @return the hostname part of the address.
   */
  public String getHostName();

  /**
   * Returns the hostname, or the String form of the address if it doesn't have a hostname (it was created using a literal).
   * @return the hostname, or String representation of the address.
   */
  public String getHostString();

  /**
   * Checks whether the address has been resolved or not.
   * @return `true` if the hostname couldn't be resolved into an `InetAddress`.
   */
  public boolean isUnresolved();

  /**
   * Constructs a string representation of this InetSocketAddress.
   * @return a string representation of this object.
   */
  public String toString();

  /**
   * Compares this object against the specified object.
   * @param obj the object to compare against.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hashcode for this socket address.
   * @return a hash code value for this socket address.
   */
  public int hashCode();
}
