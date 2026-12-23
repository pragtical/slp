import java.net.NetworkInterface;

/**
 * This class represents a Network Interface.
 */
public class NetworkInterface {

  /**
   * Get the name of this network interface.
   * @return the name of this network interface
   */
  public String getName();

  /**
   * Get an Enumeration of the InetAddresses bound to this network interface.
   * @return an Enumeration object with the InetAddresses bound to this network interface
   */
  public Enumeration<InetAddress> getInetAddresses();

  /**
   * Get a Stream of the InetAddresses bound to this network interface.
   * @return a Stream object with the InetAddresses bound to this network interface
   */
  public Stream<InetAddress> inetAddresses();

  /**
   * Get a List of the `InterfaceAddresses` of this network interface.
   * @return a `List` object with the InterfaceAddress of this network interface
   */
  public List<InterfaceAddress> getInterfaceAddresses();

  /**
   * Get an Enumeration with all the subinterfaces (also known as virtual interfaces) attached to this network interface.
   * @return an Enumeration object with all of the subinterfaces of this network interface
   */
  public Enumeration<NetworkInterface> getSubInterfaces();

  /**
   * Get a Stream of all subinterfaces (also known as virtual interfaces) attached to this network interface.
   * @return a Stream object with all of the subinterfaces of this network interface
   */
  public Stream<NetworkInterface> subInterfaces();

  /**
   * Returns the parent NetworkInterface of this interface if this is a subinterface, or `null` if it is a physical (non virtual) interface or has no parent.
   * @return The `NetworkInterface` this interface is attached to.
   */
  public NetworkInterface getParent();

  /**
   * Returns the index of this network interface.
   * @return the index of this network interface or `-1` if the index is unknown
   */
  public int getIndex();

  /**
   * Get the display name of this network interface.
   * @return a non-empty string representing the display name of this network interface, or null if no display name is available.
   */
  public String getDisplayName();

  /**
   * Searches for the network interface with the specified name.
   * @param name The name of the network interface.
   * @return A `NetworkInterface` with the specified name, or `null` if there is no network interface with the specified name.
   * @throws SocketException If an I/O error occurs.
   * @throws NullPointerException If the specified name is `null`.
   */
  public static NetworkInterface getByName(String name);

  /**
   * Get a network interface given its index.
   * @param index an integer, the index of the interface
   * @return the NetworkInterface obtained from its index, or `null` if there is no interface with such an index on the system
   * @throws SocketException if an I/O error occurs.
   * @throws IllegalArgumentException if index has a negative value
   */
  public static NetworkInterface getByIndex(int index);

  /**
   * Convenience method to search for a network interface that has the specified Internet Protocol (IP) address bound to it.
   * @param addr The `InetAddress` to search with.
   * @return A `NetworkInterface` or `null` if there is no network interface with the specified IP address.
   * @throws SocketException If an I/O error occurs.
   * @throws NullPointerException If the specified address is `null`.
   */
  public static NetworkInterface getByInetAddress(InetAddress addr);

  /**
   * Returns an `Enumeration` of all the interfaces on this machine.
   * @return an Enumeration of NetworkInterfaces found on this machine
   * @throws SocketException if an I/O error occurs, or if the platform does not have at least one configured network interface.
   */
  public static Enumeration<NetworkInterface> getNetworkInterfaces();

  /**
   * Returns a `Stream` of all the interfaces on this machine.
   * @return a Stream of NetworkInterfaces found on this machine
   * @throws SocketException if an I/O error occurs, or if the platform does not have at least one configured network interface.
   */
  public static Stream<NetworkInterface> networkInterfaces();

  /**
   * Returns whether a network interface is up and running.
   * @return `true` if the interface is up and running.
   * @throws SocketException if an I/O error occurs.
   */
  public boolean isUp();

  /**
   * Returns whether a network interface is a loopback interface.
   * @return `true` if the interface is a loopback interface.
   * @throws SocketException if an I/O error occurs.
   */
  public boolean isLoopback();

  /**
   * Returns whether a network interface is a point to point interface.
   * @return `true` if the interface is a point to point interface.
   * @throws SocketException if an I/O error occurs.
   */
  public boolean isPointToPoint();

  /**
   * Returns whether a network interface supports multicasting or not.
   * @return `true` if the interface supports Multicasting.
   * @throws SocketException if an I/O error occurs.
   */
  public boolean supportsMulticast();

  /**
   * Returns the hardware address (usually MAC) of the interface if it has one and if it can be accessed given the current privileges.
   * @return a byte array containing the address, or `null` if the address doesn't exist or is not accessible
   * @throws SocketException if an I/O error occurs.
   */
  public byte[] getHardwareAddress();

  /**
   * Returns the Maximum Transmission Unit (MTU) of this interface.
   * @return the value of the MTU for that interface.
   * @throws SocketException if an I/O error occurs.
   */
  public int getMTU();

  /**
   * Returns whether this interface is a virtual interface (also called subinterface).
   * @return `true` if this interface is a virtual interface.
   */
  public boolean isVirtual();

  /**
   * Compares this object against the specified object.
   * @param obj the object to compare against.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Return a hash for this `NetworkInterface`. Equal instances must have the same hash, but a matching hash alone does not establish equality.
   */
  public int hashCode();

  /**
   * Return a textual representation of this `NetworkInterface` for diagnostics. Avoid relying on its exact formatting for persistence.
   */
  public String toString();
}
