import java.nio.channels.MulticastChannel;

/**
 * A network channel that supports Internet Protocol (IP) multicasting.
 */
public interface MulticastChannel extends NetworkChannel {

  /**
   * Closes this channel.
   * @throws IOException If an I/O error occurs
   */
  public void close();

  /**
   * Joins a multicast group to begin receiving all datagrams sent to the group, returning a membership key.
   * @param group The multicast address to join
   * @param interf The network interface on which to join the group
   * @return The membership key
   * @throws IllegalArgumentException If the group parameter is not a `multicast` address, or the group parameter is an address type that is not supported by this channel
   * @throws IllegalStateException If the channel already has source-specific membership of the group on the interface
   * @throws UnsupportedOperationException If the channel's socket is not an Internet Protocol socket, or the platform does not support multicasting
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If an I/O error occurs
   */
  public MembershipKey join(InetAddress group, NetworkInterface interf);

  /**
   * Joins a multicast group to begin receiving datagrams sent to the group from a given source address.
   * @param group The multicast address to join
   * @param interf The network interface on which to join the group
   * @param source The source address
   * @return The membership key
   * @throws IllegalStateException If the channel is currently a member of the group on the given interface to receive all datagrams
   * @throws UnsupportedOperationException If the channel's socket is not an Internet Protocol socket, or source filtering is not supported, or the platform does not support multicasting
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If an I/O error occurs
   */
  public MembershipKey join(InetAddress group, NetworkInterface interf, InetAddress source);
}
