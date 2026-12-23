import 'dart:io';

/// The RawSocketOption is used as a parameter to Socket.setRawOption and RawSocket.setRawOption to customize the behaviour of the underlying socket.
///
/// It allows for fine grained control of the socket options, and its values will be passed to the underlying platform's implementation of setsockopt and getsockopt.
class RawSocketOption {

  /// Socket option for `IP_MULTICAST_IF`.
  int IPv4MulticastInterface;

  /// Socket option for `IPV6_MULTICAST_IF`.
  int IPv6MulticastInterface;

  /// Convenience constructor for creating a boolean based RawSocketOption.
  RawSocketOption.fromBool(int level, int option, bool value);

  /// Convenience constructor for creating an integer based RawSocketOption.
  RawSocketOption.fromInt(int level, int option, int value);

  /// Creates a RawSocketOption for RawSocket.getRawOption and RawSocket.setRawOption.
  ///
  /// The `level` and `option` arguments correspond to `level` and `optname` arguments on the `getsockopt()` and `setsockopt()` native calls.
  RawSocketOption(int level, int option, Uint8List value);

  /// The level for the option to set or get.
  ///
  /// See also:
  int level;

  /// Socket level option for `IPPROTO_IP`.
  int levelIPv4;

  /// Socket level option for `IPPROTO_IPV6`.
  int levelIPv6;

  /// Socket level option for `SOL_SOCKET`.
  int levelSocket;

  /// Socket level option for `IPPROTO_TCP`.
  int levelTcp;

  /// Socket level option for `IPPROTO_UDP`.
  int levelUdp;

  /// The numeric ID of the option to set or get.
  int option;

  /// The raw data to set, or the array to write the current option value into.
  ///
  /// This list must be the correct length for the expected option. For most options that take int or bool values, the length should be 4. For options that expect a struct (such as an in_addr_t), the length should be the correct length for that struct.
  Uint8List value;

}
