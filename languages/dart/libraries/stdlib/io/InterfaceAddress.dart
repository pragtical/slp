import 'dart:io';

/// An InternetAddress bound to a NetworkInterface, extended with network configuration details.
///
/// In addition to the address itself, provides the prefix length (also known as subnet mask length) and, for IPv4 addresses, the broadcast address of the network.
class InterfaceAddress implements InternetAddress {

  /// The broadcast address of this network.
  ///
  /// Only IPv4 networks have broadcast addresses. Returns `null` for IPv6 addresses.
  InternetAddress? broadcast;

  /// The prefix length of the network, also known as the subnet mask length.
  ///
  /// For example, a prefix length of `24` corresponds to a subnet mask of `255.255.255.0` in IPv4. For IPv6, a prefix length of `64` means the first 64 bits of the address are the network prefix.
  int prefixLength;

}
