import mail.imap

/**
 * The Imap class provides an interface for connecting to an IMAP (Internet Mail Access Protocol)
 * server and interacting with the server via the IMAP protocol.
 *
 * This class includes operations for creating, deleting, and renaming mailboxes, checking for new
 * messages, permanently removing messages, setting and clearing flags searching, and selective
 * fetching of message attributes, texts, and portions.
 */
class Imap {

  /**
   * The Imap class accepts a dictionary that can be used to configure how
   * it behaves. The dictionary can contain one or more of the following.
   *
   * - __host__: The host address of the Imap server. (Default: localhost)
   * - __port__: The port number of the Imap server. (Default: 143)
   * - __username__: The access username for the Imap user.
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
  Imap(options) {}

  /**
   * Executes an IMAP command.
   *
   * @param string command The command to execute.
   * @param string? path The path segment of the request url.
   * @returns string The response from the server.
   */
  exec(command, path) {}

  /**
   * Gets a list of the mailbox directories on the server.
   *
   * @param string? path
   * @returns list
   */
  get_dirs(path) {}

  /**
   * Gets a list of mailbox directories subscribed to by the current
   * user on the server.
   *
   * @returns list
   */
  get_subscribed_dirs() {}

  /**
   * Instructs the server that the client now wishes to select a particular mailbox or folder
   * with the name _name_, and any commands that relate to a folder should assume this folder
   * as the target of that command. For example, an INBOX or a subfolder such as,
   * "To Do.This Weekend". Once a mailbox is selected, the state of the connection becomes
   * "Selected".
   *
   * @see https://www.marshallsoft.com/ImapSearch.htm for more help.
   * @param string name
   * @returns dictionary
   */
  select(name) {}

  /**
   * This function does the exact same thing as `select()`, except that it selects the folder
   * in read-only mode, meaning that no changes can be effected on the folder.
   *
   * @param string name
   * @returns dictionary
   */
  examine(name) {}

  /**
   * Creates a new mailbox or folder with the given name.
   *
   * @param string name
   * @returns list
   */
  create(name) {}

  /**
   * Deletes the mailbox or folder with the given name.
   *
   * @param string name
   * @returns list
   */
  delete(name) {}

  /**
   * Renames a mailbox or folder with the name `old_name` to a the name `new_name`.
   *
   * @param string old_name
   * @param string new_name
   * @returns list
   */
  rename(old_name, new_name) {}

  /**
   * Adds the specified mailbox name to the server's set of "active" or "subscribed"
   * mailboxes for the current user as returned by `lsub()` and returns `true` if
   * successful or `false` otherwise.
   *
   * @param string name
   * @returns bool
   */
  subscribe(name) {}

  /**
   * Removes the specified mailbox name from the server's set of "active" or "subscribed"
   * mailboxes for the current user as returned by `lsub()` and returns `true` if successful
   * or `false` otherwise.
   *
   * @param string name
   * @returns bool
   */
  unsubscribe(name) {}

  /**
   * Returns a subset of names from the complete set of all names available to the client.
   * Zero or more dictionaries are returned, containing the name attributes, hierarchy delimiter,
   * and name.
   *
   * An empty ("" string) _name_ argument indicates that the mailbox name is interpreted
   * as by SELECT. A non-empty _name_ argument is the name of a mailbox or a level of mailbox
   * hierarchy, and indicates the context in which the mailbox name is interpreted.
   *
   * An empty ("" string) pattern argument is a special request to return the hierarchy delimiter
   * and the root name of the name given in the reference.
   *
   * The pattern character `*` is a wildcard, and matches zero or more characters at this position.
   * The character `%` is similar to `*`, but it does not match a hierarchy delimiter.  If the `%`
   * wildcard is the last character of a pattern argument, matching levels of hierarchy are also
   * returned.  If these levels of hierarchy are not also selectable mailboxes, they are returned
   * with the `\Noselect` pattern attribute.
   *
   * The special name `INBOX` is included in the output from `list()`, if `INBOX` is supported by
   * the server for the current user and if the uppercase string "INBOX" matches the interpreted
   * reference and pattern arguments with wildcards as described above.  The criteria for omitting
   * INBOX is whether `select('INBOX')` will return failure; it is not relevant whether the user's
   * real INBOX resides on the server or another.
   *
   * @param string name
   * @param string? pattern
   * @returns list
   */
  list(name, pattern) {}

  /**
   * Same as the `list()` function except that it returns a subset of names.
   *
   * @param string name
   * @param string? pattern
   * @returns list
   */
  lsub(name, pattern) {}

  /**
   * Requests the status of the indicated mailbox.
   *
   * It is important to know that unlike the LIST command, the STATUS command is not
   * guaranteed to be fast in its response.  Under certain circumstances, it can be
   * quite slow.
   *
   * `attrs` values being one of:
   *
   * - `MESSAGES`: The number of messages in the mailbox.
   * - `RECENT`: The number of messages with the \Recent flag set.
   * - `UIDNEXT`: The next unique identifier value of the mailbox.
   * - `UIDVALIDITY`: The unique identifier validity value of the mailbox.
   * - `UNSEEN`: The number of messages which do not have the \Seen flag set.
   *
   * `attrs` values may be separated by space. e.g. `status('INBOX', 'UIDNEXT MESSAGES')`.
   *
   * @param string name
   * @param string attrs
   * @returns bool|string
   */
  status(name, attrs) {}

  /**
   * Appends messages to a mailbox directories such as INBOX or top-level folders
   * and returns `true` if it succeeds or `false` otherwise.
   *
   * > NOTE:
   *    This isn’t a copy/move command, you must supply a full message body to
   *    append.
   * @param string folder
   * @param Message message
   * @returns bool
   */
  append(folder, message) {}

  /**
   * Requests a checkpoint of the currently selected mailbox.  A checkpoint refers to
   * any implementation-dependent housekeeping associated with the mailbox (e.g.,
   * resolving the server's in-memory state of the mailbox with the state on its disk)
   * that is not normally executed as part of each command.  A checkpoint MAY take a
   * non-instantaneous amount of real time to complete.
   *
   * If a server implementation has no such housekeeping considerations, `check()` is
   * equivalent to NOOP.
   *
   * @returns bool
   */
  check() {}

  /**
   * Permanently removes all messages that have the `\Deleted` flag set from the currently
   * selected mailbox, and returns to the authenticated state from the selected state.
   *
   * No messages are removed, and no error is given, if the mailbox is selected by an
   * `examine()` or is otherwise selected read-only.
   *
   * @returns bool
   */
  close() {}

  /**
   * Clears the deleted messages in a mailbox folder and returns `true` on
   * success or `false` otherwise.
   *
   * @param string path
   * @returns bool
   */
  expunge(path) {}

  /**
   * Finds all occurrences of the __query__ in the specified __folder__ and
   * return a list of message UIDs that matches the search query.
   *
   * The __query__ can contain a message sequence set and a number of search
   * criteria keywords including flags such as ANSWERED, DELETED, DRAFT, FLAGGED,
   * NEW, RECENT and SEEN. For more information about the search criteria please
   * see RFC-3501 section 6.4.4 for more details.
   *
   * When __query__ is empty, it defaults to `NEW`. __folder__ defaults to `INBOX`
   *  when empty.
   *
   * @see: https://datatracker.ietf.org/doc/html/rfc9051#section-6.4.4 for more.
   * @param string? query
   * @param string? folder
   */
  search(query, folder) {}

  /**
   * Retrieves a message with the give __uid__ in the specified mailbox __path__. If
   * the __uid__ is not given, it attempts to retrieve the message with a UID of 1. If
   * __path__ is not given, it will attempt to retrieve the message from the `INBOX`
   * folder.
   *
   * @param number? uid
   * @param string? path
   */
  fetch(uid, path) {}

  /**
   * Copies the specified message(s) to the end of the specified destination mailbox.
   *
   * @note COPYUID responses are not yet supported
   * @returns bool
   */
  copy(id, destination, path) {}

  /**
   * Alters data associated with a message in the mailbox.
   *
   * @note command must be one of `FLAGS`, `+FLAGS`, or `-FLAGS`, optionally with a
   *    suffix of `.SILENT`.
   * @see https://datatracker.ietf.org/doc/html/rfc9051#section-6.4.6 for more.
   * @returns bool
   */
  store(id, command, flags) {}

  /**
   * Closes the current IMAP session and disposes all associated network handles.
   */
  quit() {}

  /**
   * Returns the raw handle to the underlying networking (curl) client.
   */
  get_handle() {}

}

/**
 * Returns a new instance of the Imap class with the given options (if any) passed
 * to the constructor.
 *
 * @returns Imap
 * @default
 */
def imap(options) {}
