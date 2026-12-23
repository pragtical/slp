import http.tls_server

/**
 * TLS server
 *
 * @printable
 */
class TLSServer < HttpServer {

  /**
   * The SSL/TLS certificate file that will be used be used by a secured server for
   * serving requests.
   *
   * @type string
   * @note do not set a value to it directly. Use `load_certs()` instead.
   */
  var cert_file

  /**
   * The SSL/TLS private key file that will be used be used by a secured server for
   * serving requests.
   *
   * @type string
   * @note do not set a value to it directly. Use `load_certs()` instead.
   */
  var private_key_file

  /**
   * This value controls whether the client certificate should be verified
   * or not.
   *
   * @type boolean
   */
  var verify_certs

  /**
   * Import `http.tls_server` and use `instance.TLSServer(port, host)`.
   * @param int port
   * @param string? host
   * @constructor
   */
  TLSServer(port, host) {}

  /**
   * Loads the given SSL/TLS certificate pairs for the given SSL/TLS context.
   *
   * @param string|file cert_file
   * @param string|file|nil private_key_file
   * @returns bool
   */
  load_certs(cert_file, private_key_file) {}

  /**
   * Binds to the instance port and host and starts listening for incoming
   * connection from HTTPS clients.
   */
  listen() {}

}
