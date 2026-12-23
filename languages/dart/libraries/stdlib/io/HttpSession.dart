import 'dart:io';

/// The HttpRequest.session of an HttpRequest.
///
/// Stores arbitrary information about a browser session on the server. This information is stored in memory so it will be lost when the server exits.
class HttpSession implements Map {

  /// Destroys the session.
  ///
  /// This terminates the session and any further connections with this id will be given a new id and session.
  void destroy();

  /// The id of the current session.
  String id;

  /// Whether the session has not yet been sent to the client.
  bool isNew;

  /// Sets a callback that will be called when the session is timed out.
  ///
  /// Calling this again will overwrite the previous value.
  set onTimeout;

}
