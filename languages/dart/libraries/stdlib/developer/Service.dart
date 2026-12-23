import 'dart:developer';

/// Access information about the service protocol and control the web server that provides access to the services provided by the Dart VM for debugging and inspecting Dart programs.
class Service {

  /// Declared by `dart:developer`. Use `Service();` on `Service`.
  Service();

  /// Control the web server that the service protocol is accessed through. `enable` is used as a toggle to enable or disable the web server servicing requests. If `silenceOutput` is provided and is true, the server will not output information to the console.
  static Future<ServiceProtocolInfo> controlWebServer({ bool enable = false, bool? silenceOutput, });

  /// Get information about the service protocol (version number and Uri to access the service).
  static Future<ServiceProtocolInfo> getInfo();

  /// Returns a String token representing the ID of `isolate`.
  ///
  /// Returns null if the running Dart environment does not support the service protocol.
  static String? getIsolateID(Isolate isolate);

  /// Returns a String token representing the ID of `isolate`.
  ///
  /// Returns null if the running Dart environment does not support the service protocol.
  static String? getIsolateId(Isolate isolate);

  /// Returns a String token representing the ID of `object`.
  ///
  /// Returns null if the running Dart environment does not support the service protocol.
  static String? getObjectId(Object object);

}
