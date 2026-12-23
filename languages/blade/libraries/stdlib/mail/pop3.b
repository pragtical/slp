import mail.pop3

/**
 * The POP3 class provides an interface for connecting to an POP3 (Post Office Protocol) server
 * and interacting with the server via the POP3 protocol.
 *
 * This class includes operations for creating, deleting, and renaming mailboxes, checking for new
 * messages, permanently removing messages, setting and clearing flags searching, and selective
 * fetching of message attributes, texts, and portions.
 */
class POP3 {

  /**
   * The POP3 class accepts a dictionary that can be used to configure how
   * it behaves. The dictionary can contain one or more of the following.
   *
   * - __host__: The host address of the POP3 server. (Default: localhost)
   * - __port__: The port number of the POP3 server. (Default: 110)
   * - __username__: The access username for the POP3 user.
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
  POP3(options) {}

  /**
   * Executes an POP3 command.
   *
   * @param string command The command to execute.
   * @param string? path The path segment of the request url.
   * @param bool? no_transfer Set to `true` if the command will return the requested data
   *    as response response. Default `false`.
   * @returns string The response from the server.
   */
  exec(command, path, no_transfer) {}

  /**
   * Returns a list of dictionaries containing the `uid` and `size` of each message in the
   * mail if the _uid_ argument is not given or the content of the message identified by the
   * given _uid_.
   *
   * @param number? uid
   * @returns list[dictionary]|string
   */
  list(uid) {}

  /**
   * Returns a list of dictionaries containing the `uid` and `id` for every message in the mailbox
   * based on their unique ids.
   *
   * @returns list[dictionary]
   */
  uid_list() {}

  /**
   * Retrieves the whole message with the specified _uid_.
   *
   * @param number uid
   * @returns string
   */
  retr(uid) {}

  /**
   * Returns a dictionary containing the message `count` and `size` of the mailbox.
   *
   * @returns dictionary
   */
  stat() {}

  /**
   * Instructs the POP3 server to mark the message _uid_ as deleted. Any future reference
   * to the message-number associated with the message in a POP3 command generates an error.
   * The POP3 server does not actually delete the message until the POP3 session enters the
   * UPDATE state.
   *
   * @param number uid
   */
  delete(uid) {}

  /**
   * Does nothing. It merely ask the server to reply with a positive response.
   *
   * @note It's useful for a keep-alive.
   */
  noop() {}

  /**
   * Instructs the server to unmark any messages have been marked as deleted.
   */
  rset() {}

  /**
   * Retrieves the header for the message identified by `uid` plus `count` lines
   * of the message after the header of message.
   *
   * @param number uid
   * @param number? count (Default: 0)
   * @returns string
   */
  top(uid, count) {}

  /**
   * Closes the current POP3 session and disposes all associated network handles.
   */
  quit() {}

  /**
   * Returns the raw handle to the underlying networking (curl) client.
   */
  get_handle() {}

}

/**
 * Returns a new instance of the POP3 class with the given options (if any) passed
 * to the constructor.
 *
 * @returns POP3
 * @default
 */
def pop3(options) {}
