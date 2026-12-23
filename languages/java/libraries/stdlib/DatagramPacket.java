import java.net.DatagramPacket;

/**
 * This class represents a datagram packet.
 */
public class DatagramPacket {

  /**
   * Constructs a `DatagramPacket` for receiving packets of length `length`, specifying an offset into the buffer.
   * @param buf buffer for holding the incoming datagram.
   * @param offset the offset for the buffer
   * @param length the number of bytes to read.
   * @throws IllegalArgumentException if the length or offset is negative, or if the length plus the offset is greater than the length of the packet's given buffer.
   */
  public DatagramPacket(byte[] buf, int offset, int length);

  /**
   * Constructs a `DatagramPacket` for receiving packets of length `length`.
   * @param buf buffer for holding the incoming datagram.
   * @param length the number of bytes to read.
   * @throws IllegalArgumentException if the length is negative or if the length is greater than the length of the packet's given buffer.
   */
  public DatagramPacket(byte[] buf, int length);

  /**
   * Constructs a datagram packet for sending packets of length `length` with offset `offset` to the specified port number on the specified host.
   * @param buf the packet data.
   * @param offset the packet data offset.
   * @param length the packet data length.
   * @param address the destination address, or `null`.
   * @param port the destination port number.
   * @throws IllegalArgumentException if the length or offset is negative, or if the length plus the offset is greater than the length of the packet's given buffer, or if the port is out of range.
   */
  public DatagramPacket(byte[] buf, int offset, int length, InetAddress address, int port);

  /**
   * Constructs a datagram packet for sending packets of length `length` with offset `offset` to the specified port number on the specified host.
   * @param buf the packet data.
   * @param offset the packet data offset.
   * @param length the packet data length.
   * @param address the destination socket address.
   * @throws IllegalArgumentException if address is null or its type is not supported, or if the length or offset is negative, or if the length plus the offset is greater than the length of the packet's given buffer.
   */
  public DatagramPacket(byte[] buf, int offset, int length, SocketAddress address);

  /**
   * Constructs a datagram packet for sending packets of length `length` to the specified port number on the specified host.
   * @param buf the packet data.
   * @param length the packet length.
   * @param address the destination address, or `null`.
   * @param port the destination port number.
   * @throws IllegalArgumentException if the length is negative, or if the length is greater than the length of the packet's given buffer, or if the port is out of range.
   */
  public DatagramPacket(byte[] buf, int length, InetAddress address, int port);

  /**
   * Constructs a datagram packet for sending packets of length `length` to the specified port number on the specified host.
   * @param buf the packet data.
   * @param length the packet length.
   * @param address the destination address.
   * @throws IllegalArgumentException if address is null or its type is not supported, or if the length is negative, or if the length is greater than the length of the packet's given buffer, or if the port is out of range.
   */
  public DatagramPacket(byte[] buf, int length, SocketAddress address);

  /**
   * Returns the IP address of the machine to which this datagram is being sent or from which the datagram was received, or `null` if not set.
   * @return the IP address of the machine to which this datagram is being sent or from which the datagram was received.
   */
  public InetAddress getAddress();

  /**
   * Returns the port number on the remote host to which this datagram is being sent or from which the datagram was received, or 0 if not set.
   * @return the port number on the remote host to which this datagram is being sent or from which the datagram was received.
   */
  public int getPort();

  /**
   * Returns the data buffer.
   * @return the buffer used to receive or send data
   */
  public byte[] getData();

  /**
   * Returns the offset of the data to be sent or the offset of the data received.
   * @return the offset of the data to be sent or the offset of the data received.
   */
  public int getOffset();

  /**
   * Returns the length of the data to be sent or the length of the data received.
   * @return the length of the data to be sent or the length of the data received.
   */
  public int getLength();

  /**
   * Set the data buffer for this packet.
   * @param buf the buffer to set for this packet
   * @param offset the offset into the data
   * @param length the length of the data and/or the length of the buffer used to receive data
   * @throws IllegalArgumentException if the length or offset is negative, or if the length plus the offset is greater than the length of the packet's given buffer.
   */
  public void setData(byte[] buf, int offset, int length);

  /**
   * Sets the IP address of the machine to which this datagram is being sent.
   * @param iaddr the `InetAddress`, or `null`.
   */
  public void setAddress(InetAddress iaddr);

  /**
   * Sets the port number on the remote host to which this datagram is being sent.
   * @param iport the port number
   * @throws IllegalArgumentException if the port is out of range
   */
  public void setPort(int iport);

  /**
   * Sets the SocketAddress (usually IP address + port number) of the remote host to which this datagram is being sent.
   * @param address the `SocketAddress`
   * @throws IllegalArgumentException if address is null or is a SocketAddress subclass not supported.
   */
  public void setSocketAddress(SocketAddress address);

  /**
   * Returns the `SocketAddress` (usually `IP address` + `port number`) of the remote host that this packet is being sent to or is coming from.
   * @return the `SocketAddress`
   */
  public SocketAddress getSocketAddress();

  /**
   * Set the data buffer for this packet.
   * @param buf the buffer to set for this packet.
   */
  public void setData(byte[] buf);

  /**
   * Set the length for this packet.
   * @param length the length to set for this packet.
   * @throws IllegalArgumentException if the length is negative, or if the length plus the offset is greater than the length of the packet's data buffer.
   */
  public void setLength(int length);
}
