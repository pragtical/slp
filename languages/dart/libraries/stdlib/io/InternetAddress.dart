import 'dart:io';

/// An internet address or a Unix domain address.
///
/// This object holds an internet address. If this internet address is the result of a DNS lookup, the address also holds the hostname used to make the lookup. An Internet address combined with a port number represents an endpoint to which a socket can connect or a listening socket can bind.
class InternetAddress {

  /// Creates a new InternetAddress from the provided raw address bytes.
  ///
  /// If the `type` is InternetAddressType.IPv4, the `rawAddress` must have length 4. If the `type` is InternetAddressType.IPv6, the `rawAddress` must have length 16. If the `type` is InternetAddressType.unix, the `rawAddress` must be a valid UTF-8 encoded file path.
  InternetAddress.fromRawAddress(Uint8List rawAddress, { InternetAddressType? type, });

  /// Creates a new InternetAddress from a numeric address or a file path.
  ///
  /// If `type` is InternetAddressType.IPv4, `address` must be a numeric IPv4 address (dotted-decimal notation). If `type` is InternetAddressType.IPv6, `address` must be a numeric IPv6 address (hexadecimal notation). If `type` is InternetAddressType.unix, `address` must be a valid file path. If `type` is omitted, `address` must be either a numeric IPv4 or IPv6 address and the type is inferred from the format.
  InternetAddress(String address, { InternetAddressType? type, });

  /// The numeric address of the host.
  ///
  /// For IPv4 addresses this is using the dotted-decimal notation. For IPv6 it is using the hexadecimal representation. For Unix domain addresses, this is a file path.
  String address;

  /// IP version 4 any address.
  ///
  /// Use this address when listening on the addresses of all adapters using IP version 4 (IPv4).
  InternetAddress anyIPv4;

  /// IP version 6 any address.
  ///
  /// Use this address when listening on the addresses of all adapters using IP version 6 (IPv6).
  InternetAddress anyIPv6;

  /// The host used to lookup the address.
  ///
  /// If there is no host associated with the address this returns the address.
  String host;

  /// Whether the scope of the InternetAddress is a link-local.
  bool isLinkLocal;

  /// Whether the InternetAddress is a loopback address.
  bool isLoopback;

  /// Whether the scope of the InternetAddress is multicast.
  bool isMulticast;

  /// Looks up the addresses of a host.
  ///
  /// If `type` is InternetAddressType.any, it will lookup both IP version 4 (IPv4) and IP version 6 (IPv6) addresses. If `type` is either InternetAddressType.IPv4 or InternetAddressType.IPv6 it will only lookup addresses of the specified type. The order of the list can, and most likely will, change over time.
  static Future<List<InternetAddress>> lookup(String host, { InternetAddressType type = InternetAddressType.any, });

  /// IP version 4 loopback address.
  ///
  /// Use this address when listening on or connecting to the loopback adapter using IP version 4 (IPv4).
  InternetAddress loopbackIPv4;

  /// IP version 6 loopback address.
  ///
  /// Use this address when listening on or connecting to the loopback adapter using IP version 6 (IPv6).
  InternetAddress loopbackIPv6;

  /// The raw address of this InternetAddress.
  ///
  /// For an IP address, the result is either a 4 or 16 byte long list. For a Unix domain address, UTF-8 encoded byte sequences that represents address is returned.
  Uint8List rawAddress;

  /// Performs a reverse DNS lookup on this address
  ///
  /// Returns a new InternetAddress with the same address, but where the host field set to the result of the lookup.
  Future<InternetAddress> reverse();

  /// Attempts to parse `address` as a numeric address.
  ///
  /// Returns `null` If `address` is not a numeric IPv4 (dotted-decimal notation) or IPv6 (hexadecimal representation) address.
  static InternetAddress? tryParse(String address);

  /// The address family of the InternetAddress.
  InternetAddressType type;

}
