import http.server

/**
 * HTTP server.
 *
 * @printable
 */
class HttpServer {

  /**
   * The host address to which this server will be bound. Default value is
   * socket.IP_LOCAL (127.0.0.1)
   * @type string
   */
  var host

  /**
   * The port to which this server will be bound to on the host.
   * @type number
   */
  var port

  /**
   * The working Socket instance for the HttpServer.
   * @type [[socket.Socket]]
   */
  var socket

  /**
   * A boolean value indicating whether to reuse socket addresses or not.
   * Default value is `true`.
   * @type bool
   */
  var reuse_address

  /**
   * The timeout in milliseconds after which an attempt to read clients
   * request data will be terminated. Default value is 2,000 (2 seconds).
   * @type number
   */
  var read_timeout

  /**
   * The timeout in milliseconds after which an attempt to write response data to
   * clients will be terminated.
   *
   * If we cannot send response to a client after the stipulated time, it will be
   * assumed such clients have disconnected and existing connections for that
   * client will be closed and their respective sockets will be discarded. Default
   * value is 2,000 (2 seconds).
   *
   * @type number
   */
  var write_timeout

  /**
   * Import `http.server` and use `instance.HttpServer(port, host)`.
   * @param int port
   * @param string? host
   * @constructor
   */
  HttpServer(port, host) {}

  /**
   * Stops the server.
   */
  close() {}

  /**
   * Adds a function to be called when a new client connects.
   *
   * @note Function _function_ MUST accept at one parameter which will be passed the client Socket object.
   * @note Multiple `on_connect()` may be set on a single instance.
   * @param function(1) function
   */
  on_connect(function) {}

  /**
   * Adds a function to be called when a new client disconnects.
   *
   * @note Function _function_ MUST accept at one parameter which will be passed the client.
   * @note Multiple `on_disconnect()` may be set on a single instance.
   * @param function(1) function
   */
  on_disconnect(function) {}

  /**
   * Adds a function to be called when the server receives a message from a client.
   *
   * > Function _fn_ MUST accept TWO parameters. First parameter will accept the HttpRequest
   * > object and the second will accept the HttpResponse object.
   *
   * @note Multiple `on_receive()` may be set on a single instance.
   * @param function(2) handler
   */
  on_receive(handler) {}

  /**
   * Adds a function to be called when the server sends a reply to a client.
   *
   * > Function _function_ MUST accept one parameter which will be passed the HttpResponse object.
   *
   * @note Multiple `on_sent()` may be set on a single instance.
   * @param function(1) function
   */
  on_reply(function) {}

  /**
   * Adds a function to be called when the server encounters an error with a client.
   *
   * > Function _function_ MUST accept two parameters. The first argument will be passed the
   * > `Exception` object and the second will be passed the client `Socket` object.
   *
   * @note Multiple `on_error()` may be set on a single instance.
   * @param function(2) function
   */
  on_error(function) {}

  /**
   * Sets up a request handler that will be called when a request with the given method
   * has a path that matches the one specified.
   *
   * If the path ends with a `/`, it also matches all routes that starts with the path
   * so long as there is no other path that matches the request better. The exception
   * to this is when the path is an ordinary `/` (root path) in which case it won't
   * match any other route except for the root path.
   *
   * For example, if the path is declared as `/user/`, it will match the request for
   * `/user/record/1` unless another handle has been registered for `/user/record` in
   * which case the handle for `/user/record` will handle the request since it is the
   * handler for the closest path.
   *
   * @param string method
   * @param string path
   * @param function(2) handler
   */
  handle(method, path, handler) {}

  /**
   * Sets up the handle to invoke when a request is not processed. That is, when it does
   * not match a registered route and no `on_receive()` handler is set.
   *
   * @param function(2) handler
   */
  none_handler(handler) {}

  /**
   * Setup the given base_path to serve static files from the given directory.
   *
   * If cache is set to true, and a default value is not set for tag, static
   * file tagging will be automatically enabled.
   *
   * @param string base_path
   * @param string directory
   * @param number? cache_age = 0
   * @param bool? tag = false
   */
  serve_files(base_path, directory, cache_age, tag) {}

  /**
   * Binds to the instance port and host and starts listening for incoming
   * connection from HTTP clients.
   */
  listen() {}

}
