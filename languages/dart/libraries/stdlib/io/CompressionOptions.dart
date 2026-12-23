import 'dart:io';

/// Options controlling compression in a WebSocket.
///
/// A CompressionOptions instance can be passed to WebSocket.connect, or used in other similar places where WebSocket compression is configured.
class CompressionOptions {

  /// Declared by `dart:io`. Use `CompressionOptions({ bool clientNoContextTakeover = false, bool serverNoContextTakeover = false, int? clientMaxWindowBits, int? serverMaxWindowBits, bool enabled = true, });` on `CompressionOptions`.
  CompressionOptions({ bool clientNoContextTakeover = false, bool serverNoContextTakeover = false, int? clientMaxWindowBits, int? serverMaxWindowBits, bool enabled = true, });

  /// The maximal window size bit count requested by the client.
  ///
  /// The windows size for the compression is always a power of two, so the number of bits precisely determines the window size.
  int? clientMaxWindowBits;

  /// Whether the client will reuse its compression instances.
  bool clientNoContextTakeover;

  /// Default WebSocket compression configuration.
  ///
  /// Enables compression with default window sizes and no reuse. This is the default options used by WebSocket.connect if no CompressionOptions is supplied.
  static const CompressionOptions compressionDefault;

  /// No-compression configuration.
  ///
  /// Disables compression when used as compression configuration for a WebSocket.
  static const CompressionOptions compressionOff;

  /// Whether WebSocket compression is enabled.
  ///
  /// If not enabled, the remaining fields have no effect, and the compressionOff instance can, and should, be reused instead of creating a new instance with compression disabled.
  bool enabled;

  /// The maximal window size bit count requested by the server.
  ///
  /// The windows size for the compression is always a power of two, so the number of bits precisely determines the window size.
  int? serverMaxWindowBits;

  /// Whether the server will reuse its compression instances.
  bool serverNoContextTakeover;

}
