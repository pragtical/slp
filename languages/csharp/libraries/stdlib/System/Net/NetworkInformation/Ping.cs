using System.Net.NetworkInformation;

/// <summary>Allows an application to determine whether a remote computer is accessible over the network.</summary>
public class Ping : Component {

  /// <summary>Occurs when an asynchronous operation to send an Internet Control Message Protocol (ICMP) echo message and receive the corresponding ICMP echo reply message completes or is canceled.</summary>
  public event PingCompletedEventHandler PingCompleted;

  /// <summary>Initializes a new instance of the `System.Net.NetworkInformation.Ping` class.</summary>
  public Ping();

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message to the computer that has the specified `System.Net.IPAddress`, and receive a corresponding ICMP echo reply message from that computer.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that provides information about the ICMP echo reply message, if one was received, or describes the reason for the failure if no message was received.</returns>
  public PingReply Send(IPAddress address);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receive a corresponding ICMP echo reply message from that computer. This method allows you to specify a time-out value for the operation.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that provides information about the ICMP echo reply message if one was received, or provides the reason for the failure if no message was received.</returns>
  public PingReply Send(IPAddress address, int timeout);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.ArgumentNullException">`address` or `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that provides information about the ICMP echo reply message, if one was received, or provides the reason for the failure, if no message was received. The method will return `System.Net.NetworkInformation.IPStatus.PacketTooBig` if the packet exceeds the Maximum Transmission Unit (MTU).</returns>
  public PingReply Send(IPAddress address, int timeout, byte[] buffer);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress` and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation and control fragmentation and Time-to-Live values for the ICMP echo message packet.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.ArgumentNullException">`address` or `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that provides information about the ICMP echo reply message, if one was received, or provides the reason for the failure, if no message was received. The method will return `System.Net.NetworkInformation.IPStatus.PacketTooBig` if the packet exceeds the Maximum Transmission Unit (MTU).</returns>
  public PingReply Send(IPAddress address, int timeout, byte[] buffer, PingOptions options);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message to the specified computer, and receive a corresponding ICMP echo reply message from that computer.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string ("").</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that provides information about the ICMP echo reply message, if one was received, or provides the reason for the failure, if no message was received.</returns>
  public PingReply Send(string hostNameOrAddress);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message to the specified computer, and receive a corresponding ICMP echo reply message from that computer. This method allows you to specify a time-out value for the operation.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that provides information about the ICMP echo reply message if one was received, or provides the reason for the failure if no message was received.</returns>
  public PingReply Send(string hostNameOrAddress, int timeout);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string (""). -or- `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that provides information about the ICMP echo reply message if one was received, or provides the reason for the failure if no message was received.</returns>
  public PingReply Send(string hostNameOrAddress, int timeout, byte[] buffer);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation and control fragmentation and Time-to-Live values for the ICMP packet.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is a zero-length string. -or- `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  /// <returns>A `System.Net.NetworkInformation.PingReply` object that provides information about the ICMP echo reply message if one was received, or provides the reason for the failure if no message was received.</returns>
  public PingReply Send(string hostNameOrAddress, int timeout, byte[] buffer, PingOptions options);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message to the computer that has the specified `System.Net.IPAddress`, and to receive a corresponding ICMP echo reply message from that computer.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">A value that specifies the maximum amount of time (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` or `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` represents a time less than zero milliseconds or greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.ArgumentException">The `buffer`'s size is greater than 65,500 bytes.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to SendAsync is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>Information about the ICMP echo reply message, if one was received, or the reason for the failure, if no message was received.</returns>
  public PingReply Send(IPAddress address, TimeSpan timeout, byte[] buffer, PingOptions options);

  /// <summary>Attempts to send an Internet Control Message Protocol (ICMP) echo message to the specified computer, and to receive a corresponding ICMP echo reply message from that computer.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">A value that specifies the maximum amount of time (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` or `hostNameOrAddress` is `null` or `hostNameOrAddress` is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` represents a time less than zero milliseconds or greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.ArgumentException">The `buffer`'s size is greater than 65,500 bytes.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to SendAsync is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>Information about the ICMP echo reply message, if one was received, or the reason for the failure, if no message was received.</returns>
  public PingReply Send(string hostNameOrAddress, TimeSpan timeout, byte[] buffer, PingOptions options);

  /// <summary>Asynchronously attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation and control fragmentation and Time-to-Live values for the ICMP echo message packet.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <param name="userToken">An object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` or `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`address` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  public void SendAsync(IPAddress address, int timeout, byte[] buffer, PingOptions options, object userToken);

  /// <summary>Asynchronously attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="userToken">An object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` or `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`address` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  public void SendAsync(IPAddress address, int timeout, byte[] buffer, object userToken);

  /// <summary>Asynchronously attempts to send an Internet Control Message Protocol (ICMP) echo message to the computer that has the specified `System.Net.IPAddress`, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="userToken">An object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `System.Net.NetworkInformation.Ping.SendAsync(System.Net.IPAddress,System.Int32,System.Byte[],System.Object)` method is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`address` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  public void SendAsync(IPAddress address, int timeout, object userToken);

  /// <summary>Asynchronously attempts to send an Internet Control Message Protocol (ICMP) echo message to the computer that has the specified `System.Net.IPAddress`, and receive a corresponding ICMP echo reply message from that computer.</summary>
  /// <param name="address">An `System.Net.IPAddress` that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="userToken">An object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to the `erload:System.Net.NetworkInformation.Ping.SendAsync` method is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`address` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  public void SendAsync(IPAddress address, object userToken);

  /// <summary>Asynchronously attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation and control fragmentation and Time-to-Live values for the ICMP packet.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <param name="userToken">An object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string (""). -or- `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`hostNameOrAddress` could not be resolved to a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  public void SendAsync(string hostNameOrAddress, int timeout, byte[] buffer, PingOptions options, object userToken);

  /// <summary>Asynchronously attempts to send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="userToken">An object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string (""). -or- `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`hostNameOrAddress` could not be resolved to a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  public void SendAsync(string hostNameOrAddress, int timeout, byte[] buffer, object userToken);

  /// <summary>Asynchronously attempts to send an Internet Control Message Protocol (ICMP) echo message to the specified computer, and receive a corresponding ICMP echo reply message from that computer. This overload allows you to specify a time-out value for the operation.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">An `System.Int32` value that specifies the maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="userToken">An object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`hostNameOrAddress` could not be resolved to a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  public void SendAsync(string hostNameOrAddress, int timeout, object userToken);

  /// <summary>Asynchronously attempts to send an Internet Control Message Protocol (ICMP) echo message to the specified computer, and receive a corresponding ICMP echo reply message from that computer.</summary>
  /// <param name="hostNameOrAddress">A `System.String` that identifies the computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="userToken">An object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string ("").</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `System.Net.NetworkInformation.Ping.SendAsync(System.String,System.Object)` method is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`hostNameOrAddress` could not be resolved to a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  public void SendAsync(string hostNameOrAddress, object userToken);

  /// <summary>Cancels all pending asynchronous requests to send an Internet Control Message Protocol (ICMP) echo message and receives a corresponding ICMP echo reply message.</summary>
  public void SendAsyncCancel();

  /// <summary>Send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receives a corresponding ICMP echo reply message from that computer as an asynchronous operation.</summary>
  /// <param name="address">An IP address that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendPingAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`address` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(IPAddress address);

  /// <summary>Send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receives a corresponding ICMP echo reply message from that computer as an asynchronous operation. This overload allows you to specify a time-out value for the operation.</summary>
  /// <param name="address">An IP address that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">The maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to the `erload:System.Net.NetworkInformation.Ping.SendAsync` method is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`address` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(IPAddress address, int timeout);

  /// <summary>Send an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receives a corresponding ICMP echo reply message from that computer as an asynchronous operation. This overload allows you to specify a time-out value for the operation and a buffer to use for send and receive.</summary>
  /// <param name="address">An IP address that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">The maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` or `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendPingAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`address` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65,500 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(IPAddress address, int timeout, byte[] buffer);

  /// <summary>Sends an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receives a corresponding ICMP echo reply message from that computer as an asynchronous operation. This overload allows you to specify a time-out value for the operation, a buffer to use for send and receive, and control fragmentation and Time-to-Live values for the ICMP echo message packet.</summary>
  /// <param name="address">An IP address that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">The maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` or `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendPingAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`address` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65,500 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(IPAddress address, int timeout, byte[] buffer, PingOptions options);

  /// <summary>Sends an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the computer that has the specified `System.Net.IPAddress`, and receives a corresponding ICMP echo reply message from that computer as an asynchronous operation. This overload allows you to specify a time-out value for the operation, a buffer to use for send and receive, control fragmentation and Time-to-Live values, and a `System.Threading.CancellationToken` for the ICMP echo message packet.</summary>
  /// <param name="address">An IP address that identifies the computer that is the destination for the ICMP echo message.</param>
  /// <param name="timeout">The amount of time (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(IPAddress address, TimeSpan timeout, byte[] buffer = default, PingOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Sends an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receive a corresponding ICMP echo reply message from that computer as an asynchronous operation.</summary>
  /// <param name="hostNameOrAddress">The computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string ("").</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `System.Net.NetworkInformation.Ping.SendAsync(System.String,System.Object)` method is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`hostNameOrAddress` could not be resolved to a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(string hostNameOrAddress);

  /// <summary>Sends an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receive a corresponding ICMP echo reply message from that computer as an asynchronous operation. This overload allows you to specify a time-out value for the operation.</summary>
  /// <param name="hostNameOrAddress">The computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">The maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to the `erload:System.Net.NetworkInformation.Ping.SendAsync` method is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`hostNameOrAddress` is not a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(string hostNameOrAddress, int timeout);

  /// <summary>Sends an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receive a corresponding ICMP echo reply message from that computer as an asynchronous operation. This overload allows you to specify a time-out value for the operation and a buffer to use for send and receive.</summary>
  /// <param name="hostNameOrAddress">The computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">The maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string (""). -or- `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`hostNameOrAddress` could not be resolved to a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(string hostNameOrAddress, int timeout, byte[] buffer);

  /// <summary>Sends an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receive a corresponding ICMP echo reply message from that computer as an asynchronous operation. This overload allows you to specify a time-out value for the operation, a buffer to use for send and receive, and control fragmentation and Time-to-Live values for the ICMP echo message packet.</summary>
  /// <param name="hostNameOrAddress">The computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">The maximum number of milliseconds (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null` or is an empty string (""). -or- `buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">A call to `erload:System.Net.NetworkInformation.Ping.SendAsync` is in progress.</exception>
  /// <exception cref="T:System.Net.NetworkInformation.PingException">An exception was thrown while sending or receiving the ICMP messages. See the inner exception for the exact exception that was thrown.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">`hostNameOrAddress` could not be resolved to a valid IP address.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The size of `buffer` exceeds 65500 bytes.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 7 and later versions only on Linux: The process is non-privileged, and `buffer` is not empty.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(string hostNameOrAddress, int timeout, byte[] buffer, PingOptions options);

  /// <summary>Sends an Internet Control Message Protocol (ICMP) echo message with the specified data buffer to the specified computer, and receives a corresponding ICMP echo reply message from that computer as an asynchronous operation. This overload allows you to specify a time-out value for the operation, a buffer to use for send and receive, control fragmentation and Time-to-Live values, and a `System.Threading.CancellationToken` for the ICMP echo message packet.</summary>
  /// <param name="hostNameOrAddress">The computer that is the destination for the ICMP echo message. The value specified for this parameter can be a host name or a string representation of an IP address.</param>
  /// <param name="timeout">The amount of time (after sending the echo message) to wait for the ICMP echo reply message.</param>
  /// <param name="buffer">A `System.Byte` array that contains data to be sent with the ICMP echo message and returned in the ICMP echo reply message. The array cannot contain more than 65,500 bytes.</param>
  /// <param name="options">A `System.Net.NetworkInformation.PingOptions` object used to control fragmentation and Time-to-Live values for the ICMP echo message packet.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<PingReply> SendPingAsync(string hostNameOrAddress, TimeSpan timeout, byte[] buffer = default, PingOptions options = default, CancellationToken cancellationToken = default);
}
