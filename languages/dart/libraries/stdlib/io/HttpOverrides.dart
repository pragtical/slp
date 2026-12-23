import 'dart:io';

/// This class facilitates overriding HttpClient with a mock implementation. It should be extended by another class in client code with overrides that construct a mock implementation. The implementation in this base class defaults to the actual HttpClient implementation. For example:
class HttpOverrides {

  /// Declared by `dart:io`. Use `HttpOverrides();` on `HttpOverrides`.
  HttpOverrides();

  /// Returns a new HttpClient using the given `context`.
  ///
  /// When this override is installed, this function overrides the behavior of `new HttpClient`.
  HttpClient createHttpClient(SecurityContext? context);

  /// Declared by `dart:io`. Use `HttpOverrides? current;` on `HttpOverrides`.
  HttpOverrides? current;

  /// Resolves the proxy server to be used for HTTP connections.
  ///
  /// When this override is installed, this function overrides the behavior of `HttpClient.findProxyFromEnvironment`.
  String findProxyFromEnvironment(Uri url, Map<String, String>? environment);

  /// The HttpOverrides to use in the root Zone.
  ///
  /// These are the HttpOverrides that will be used in the root Zone, and in Zone's that do not set HttpOverrides and whose ancestors up to the root Zone do not set HttpOverrides.
  set global;

  /// Runs `body` in a fresh Zone using the overrides found in `overrides`.
  ///
  /// Note that `overrides` should be an instance of a class that extends HttpOverrides.
  static R runWithHttpOverrides<R>(R body(), HttpOverrides overrides);

  /// Runs `body` in a fresh Zone using the provided overrides.
  static R runZoned<R>(R body(), { HttpClient createHttpClient( SecurityContext? )?, String findProxyFromEnvironment( Uri uri, Map<String, String>? environment )?, });

}
