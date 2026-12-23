import 'dart:developer';

/// A response to a service protocol extension RPC.
///
/// If the RPC was successful, use ServiceExtensionResponse.result, otherwise use ServiceExtensionResponse.error.
class ServiceExtensionResponse {

  /// Creates an error response to a service protocol extension RPC.
  ///
  /// Requires `errorCode` to be invalidParams or between extensionErrorMin and extensionErrorMax. Requires `errorDetail` to be a JSON object encoded as a string. When forming the JSON-RPC message `errorDetail` will be inlined directly.
  ServiceExtensionResponse.error(int errorCode, String errorDetail);

  /// Creates a successful response to a service protocol extension RPC.
  ///
  /// Requires `result` to be a JSON object encoded as a string. When forming the JSON-RPC message `result` will be inlined directly.
  ServiceExtensionResponse.result(String result);

  /// The error code associated with a failed service protocol extension RPC.
  int? errorCode;

  /// The details of a failed service protocol extension RPC.
  String? errorDetail;

  /// Generic extension error code.
  static const int extensionError;

  /// Maximum extension provided error code.
  static const int extensionErrorMax;

  /// Minimum extension provided error code.
  static const int extensionErrorMin;

  /// Invalid method parameter(s) error code.
  static const int invalidParams;

  /// Determines if this response represents an error.
  bool isError();

  /// The result of a successful service protocol extension RPC.
  String? result;

}
