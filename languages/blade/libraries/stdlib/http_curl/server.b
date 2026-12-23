import http_curl.server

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
   * @type {Socket}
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
   * Import `http_curl.server` and use `instance.HttpServer(port, host)`.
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
   * @note Function _function_ MUST accept at one parameter which will be passed the client information.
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
   * Binds to the instance port and host and starts listening for incoming
   * connection from HTTP clients.
   */
  listen() {}

}
