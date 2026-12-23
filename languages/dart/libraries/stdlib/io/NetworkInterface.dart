import 'dart:io';

/// A NetworkInterface represents an active network interface on the current system. It contains a list of InterfaceAddresses that are bound to the interface.
class NetworkInterface {

  /// The list of InterfaceAddresses currently bound to this NetworkInterface.
  List<InterfaceAddress> addresses;

  /// The index of the NetworkInterface.
  int index;

  /// Query the system for NetworkInterfaces.
  ///
  /// If `includeLoopback` is `true`, the returned list will include the loopback device. Default is `false`.
  static Future<List<NetworkInterface>> list({ bool includeLoopback = false, bool includeLinkLocal = false, InternetAddressType type = InternetAddressType.any, });

  /// Whether the list method is supported.
  ///
  /// The list method is supported on all platforms supported by Dart so this property is always true.
  bool listSupported;

  /// The name of the NetworkInterface.
  String name;

}
