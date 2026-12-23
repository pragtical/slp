import java.nio.channels.MembershipKey;

/**
 * A token representing the membership of an Internet Protocol (IP) multicast group.
 */
public class MembershipKey {

  /**
   * Tells whether or not this membership is valid.
   * @return `true` if this membership key is valid, `false` otherwise
   */
  public boolean isValid();

  /**
   * Drop membership.
   */
  public void drop();

  /**
   * Block multicast datagrams from the given source address.
   * @param source The source address to block
   * @return This membership key
   * @throws IllegalArgumentException If the `source` parameter is not a unicast address or is not the same address type as the multicast group
   * @throws IllegalStateException If this membership key is source-specific or is no longer valid
   * @throws UnsupportedOperationException If the underlying operating system does not support source filtering
   * @throws IOException If an I/O error occurs
   */
  public MembershipKey block(InetAddress source);

  /**
   * Unblock multicast datagrams from the given source address that was previously blocked using the `block` method.
   * @param source The source address to unblock
   * @return This membership key
   * @throws IllegalStateException If the given source address is not currently blocked or the membership key is no longer valid
   */
  public MembershipKey unblock(InetAddress source);

  /**
   * Returns the channel for which this membership key was created.
   * @return the channel
   */
  public MulticastChannel channel();

  /**
   * Returns the multicast group for which this membership key was created.
   * @return the multicast group
   */
  public InetAddress group();

  /**
   * Returns the network interface for which this membership key was created.
   * @return the network interface
   */
  public NetworkInterface networkInterface();

  /**
   * Returns the source address if this membership key is source-specific, or `null` if this membership is not source-specific.
   * @return The source address if this membership key is source-specific, otherwise `null`
   */
  public InetAddress sourceAddress();
}
