import mail.smtp

/**
 * Transport class can be used to send email messages through an SMTP server.
 *
 * The class constructor takes a single argument options, which should be a
 * dictionary containing various options for the connection. If the options
 * are not provided or are not a dictionary, the constructor will raise an
 * exception.
 *
 * The class uses the options to set various properties such as the host and
 * port of the SMTP server, the username and password for authentication, and
 * various options for connecting to the server such as the use of TLS, and
 * timeout.
 */
class Transport {

  /**
   * Import `mail.smtp` and use `smtp.messages`.
   */
  var messages

  /**
   * The Transport class accepts a dictionary that can be used to configure how
   * it behaves. The dictionary can contain one or more of the following.
   *
   * - __host__: The host address of the SMTP server. (Default: localhost)
   * - __port__: The port number of the SMTP server. (Default: 465)
   * - __username__: The access username for the SMTP user.
   * - __password__: The password for the connection user.
   * - __tls__: The TLS mode of the connection. One of [[ssl.TLS_TRY]] (default), [[ssl.TLS_CONTROL]],
   *    [[ssl.TLS_ALL]] or [[ssl.TLS_NONE]].
   * - __debug__: Whether to print debug information or not. (Default: false)
   * - __verify_peer__: If the peer certificate should be verified or not. (Default: false)
   * - __verify_host__: If the host certificate should be verified or not. (Default: false)
   * - __proxy__: The address of the proxy server if any.
   * - __proxy_username__: The username for the proxy connection.
   * - __proxy_password__: The password for the user of the proxy connection.
   * - __verify_proxy_peer__: If the peer certificate of the proxy should be verified or
   *    not. (Default: The value of __verify_peer__)
   * - __verify_proxy_host__: If the host certificate of the proxy should be verified or
   *    not. (Default: The value of __verify_host__)
   * - __timeout__: The request timeout in milliseconds. (Default: 30,000)
   *
   * @param dict? options
   * @constructor
   */
  Transport(options) {}

  /**
   * Adds an email message to the list of messages to be sent.
   *
   * @param Message message
   * @returns Transport
   */
  add_message(message) {}

  /**
   * Tests the connection to the SMTP server
   *
   * @returns bool
   */
  test_connection() {}

  /**
   * Verifies an email address
   *
   * @param string address
   * @returns bool
   */
  verify(address) {}

  /**
   * Send the email messages and returns `true` if the message was successfully
   * sent or `false` otherwise.
   *
   * @returns bool
   */
  send() {}

}

/**
 * Returns a new instance of SMTP [[mail.Transport]] with the given __options__.
 *
 * @params {dict?} options See [[mail.Transport]]
 * @returns Transport
 */
def smtp(options) {}
