import java.net.InterfaceAddress;

/**
 * This class represents a Network Interface address.
 */
public class InterfaceAddress {

  /**
   * Returns an `InetAddress` for this address.
   * @return the `InetAddress` for this address.
   */
  public InetAddress getAddress();

  /**
   * Returns an `InetAddress` for the broadcast address for this InterfaceAddress.
   * @return the `InetAddress` representing the broadcast address or `null` if there is no broadcast address.
   */
  public InetAddress getBroadcast();

  /**
   * Returns the network prefix length for this address.
   * @return a `short` representing the prefix length for the subnet of that address.
   */
  public short getNetworkPrefixLength();

  /**
   * Compares this object against the specified object.
   * @param obj the object to compare against.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hashcode for this Interface address.
   * @return a hash code value for this Interface address.
   */
  public int hashCode();

  /**
   * Converts this Interface address to a `String`.
   * @return a string representation of this Interface address.
   */
  public String toString();
}
