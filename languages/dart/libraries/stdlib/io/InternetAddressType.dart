import 'dart:io';

/// The type, or address family, of an InternetAddress.
///
/// Currently, IP version 4 (IPv4), IP version 6 (IPv6) and Unix domain address are supported. Unix domain sockets are available only on Linux, MacOS and Android.
class InternetAddressType {

  /// Declared by `dart:io`. Use `static const InternetAddressType IPv4;` on `InternetAddressType`.
  static const InternetAddressType IPv4;

  /// Declared by `dart:io`. Use `static const InternetAddressType IPv6;` on `InternetAddressType`.
  static const InternetAddressType IPv6;

  /// Declared by `dart:io`. Use `static const InternetAddressType any;` on `InternetAddressType`.
  static const InternetAddressType any;

  /// Get the name of the type, e.g. "IPv4" or "IPv6".
  String name;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:io`. Use `static const InternetAddressType unix;` on `InternetAddressType`.
  static const InternetAddressType unix;

}
