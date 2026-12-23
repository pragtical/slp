import socket

/**
 * stream socket
 */
var SOCK_STREAM

/**
 * datagram socket
 */
var SOCK_DGRAM

/**
 * raw-protocol interface
 */
var SOCK_RAW

/**
 * reliably-delivered message
 */
var SOCK_RDM

/**
 * sequenced packet stream
 */
var SOCK_SEQPACKET

/**
 * Turn on debugging info recording
 */
var SO_DEBUG

/**
 * Socket has had listen()
 */
var SO_ACCEPTCONN

/**
 * Allow local address reuse
 */
var SO_REUSEADDR

/**
 * Keep connections alive
 */
var SO_KEEPALIVE

/**
 * Just use interface addresses
 */
var SO_DONTROUTE

/**
 * Permit sending of broadcast msgs
 */
var SO_BROADCAST

/**
 * Bypass hardware when possible
 */
var SO_USELOOPBACK

/**
 * Linger on close if data present (in ticks)
 */
var SO_LINGER

/**
 * Leave received OOB data in line
 */
var SO_OOBINLINE

/**
 * Allow local address & port reuse
 */
var SO_REUSEPORT

/**
 * Timestamp received dgram traffic
 */
var SO_TIMESTAMP

/**
 * Send buffer size
 */
var SO_SNDBUF

/**
 * Receive buffer size
 */
var SO_RCVBUF

/**
 * Send low-water mark
 */
var SO_SNDLOWAT

/**
 * Receive low-water mark
 */
var SO_RCVLOWAT

/**
 * Send timeout
 */
var SO_SNDTIMEO

/**
 * Receive timeout
 */
var SO_RCVTIMEO

/**
 * Get error status and clear
 */
var SO_ERROR

/**
 * Get socket type
 */
var SO_TYPE

/**
 * Options for socket level
 */
var SOL_SOCKET

/**
 * Unspecified
 */
var AF_UNSPEC

/**
 * Local to host (pipes)
 */
var AF_UNIX

/**
 * Backward compatibility with AF_UNIX
 */
var AF_LOCAL

/**
 * Internetwork: UDP, TCP, etc.
 */
var AF_INET

/**
 * Arpanet imp addresses
 */
var AF_IMPLINK

/**
 * PUP protocols: e.g. BSP
 */
var AF_PUP

/**
 * MIT CHAOS protocols
 */
var AF_CHAOS

/**
 * XEROX NS protocols
 */
var AF_NS

/**
 * ISO protocols
 */
var AF_ISO

/**
 * ISO protocols (same as AF_ISO)
 */
var AF_OSI

/**
 * European computer manufacturers
 */
var AF_ECMA

/**
 * Datakit protocols
 */
var AF_DATAKIT

/**
 * CCITT protocols, X.25 etc
 */
var AF_CCITT

/**
 * IBM SNA
 */
var AF_SNA

/**
 * DECnet
 */
var AF_DECnet

/**
 * DEC Direct data link interface
 */
var AF_DLI

/**
 * LAT
 */
var AF_LAT

/**
 * NSC Hyperchannel
 */
var AF_HYLINK

/**
 * Apple Talk
 */
var AF_APPLETALK

/**
 * IPv6
 */
var AF_INET6

/**
 * IPPROTO_IP
 */
var IPPROTO_IP

/**
 * IPPROTO_ICMP
 */
var IPPROTO_ICMP

/**
 * IPPROTO_IGMP
 */
var IPPROTO_IGMP

/**
 * IPPROTO_IPIP
 */
var IPPROTO_IPIP

/**
 * IPPROTO_TCP
 */
var IPPROTO_TCP

/**
 * IPPROTO_EGP
 */
var IPPROTO_EGP

/**
 * IPPROTO_PUP
 */
var IPPROTO_PUP

/**
 * IPPROTO_UDP
 */
var IPPROTO_UDP

/**
 * IPPROTO_IDP
 */
var IPPROTO_IDP

/**
 * IPPROTO_TP
 */
var IPPROTO_TP

/**
 * IPPROTO_DCCP
 */
var IPPROTO_DCCP

/**
 * IPPROTO_IPV6
 */
var IPPROTO_IPV6

/**
 * IPPROTO_RSVP
 */
var IPPROTO_RSVP

/**
 * IPPROTO_GRE
 */
var IPPROTO_GRE

/**
 * IPPROTO_ESP
 */
var IPPROTO_ESP

/**
 * IPPROTO_AH
 */
var IPPROTO_AH

/**
 * IPPROTO_MTP
 */
var IPPROTO_MTP

/**
 * IPPROTO_BEETPH
 */
var IPPROTO_BEETPH

/**
 * IPPROTO_ENCAP
 */
var IPPROTO_ENCAP

/**
 * IPPROTO_PIM
 */
var IPPROTO_PIM

/**
 * IPPROTO_COMP
 */
var IPPROTO_COMP

/**
 * IPPROTO_SCTP
 */
var IPPROTO_SCTP

/**
 * IPPROTO_UDPLITE
 */
var IPPROTO_UDPLITE

/**
 * IPPROTO_MPLS
 */
var IPPROTO_MPLS

/**
 * IPPROTO_RAW
 */
var IPPROTO_RAW

/**
 * IPPROTO_MAX
 */
var IPPROTO_MAX

/**
 * Shut down the reading side
 */
var SHUT_RD

/**
 * Shut down the writing side
 */
var SHUT_WR

/**
 * Shut down both sides
 */
var SHUT_RDWR

/**
 * Maximum queue length specifiable by listen.
 */
var SOMAXCONN

/**
 * The non-designated address used to represent "no particular address"
 * (also referred to as "any address")
 *
 * @type string
 */
var IP_ANY

/**
 * The loopback address (also known as localhost).
 *
 * @type string
 */
var IP_LOCAL

/**
 * The SocketException class is the general Exception type thrown from sockets
 */
class SocketException < Exception {

}

/**
 * The Socket class provides interface for working with Socket clients
 * and servers.
 *
 * @printable
 */
class Socket {

  /**
   * This property holds the host bound, to be bound to or connected to by the current socket.
   * Whenever a host is not given, the host will default to localhost.
   *
   * @type string
   */
  var host

  /**
   * The port currently bound or connected to by the socket.
   *
   * @type int
   */
  var port

  /**
   * The socket family (which must be one of the `AF_` variables).
   * The default family for the socket is AF_INET.
   *
   * @type int
   */
  var family

  /**
   * The type of socket stream used by the socket.
   * The default socket type is `SOCK_STREAM`.
   *
   * @type int
   */
  var type

  /**
   * The current operating protocol of the socket that controls the
   * underlying behavior of the socket. The default is `IPPROTO_TCP`.
   *
   * @type int
   */
  var protocol

  /**
   * The file descriptor id of the current socket on the host machine.
   *
   * @type int
   */
  var id

  /**
   * `true` when the socket is a client to a server socket, `false` otherwise.
   *
   * @type bool
   */
  var is_client

  /**
   * `true` when the socket is bound to a given port on the device, `false`
   * otherwise.
   *
   * @type bool
   */
  var is_bound

  /**
   * `true` when the socket is connected to a server socket, `false` otherwise.
   *
   * @type bool
   */
  var is_connected

  /**
   * `true` when the socket is currently listening on a host device port as a
   * server, `false` otherwise.
   *
   * @type bool
   */
  var is_listening

  /**
   * `true` when the socket is closed, `false` otherwise.
   *
   * @type bool
   */
  var is_closed

  /**
   * `true` when the socket is shutdown, `false` otherwise.
   *
   * @type bool
   */
  var is_shutdown

  /**
   * `true` when the socket is running in a blocking mode, `false` otherwise.
   *
   * @type bool
   */
  var is_blocking

  /**
   * The property holds the reason for which the last `shutdown` operation
   * was called or `-1` if `shutdown` was never requested.
   *
   * @type int
   */
  var shutdown_reason

  /**
   * The amount of time in milliseconds that the socket waits before it
   * terminates a `send` operation. This is equal to the `SO_SNDTIMEO`.
   *
   * @type int
   */
  var send_timeout

  /**
   * The amount of time in milliseconds that the socket waits before it
   * terminates a `receive` operation. This is equal to the `SO_RCVTIMEO`.
   *
   * @type int
   */
  var receive_timeout

  /**
   * Import `socket` and use `instance.Socket(family, type, protocol, id)`.
   * @param number family
   * @param number? type
   * @param number? protocol
   * @constructor
   *
   * @example Socket(AF_INET, SOCK_STREAM, IPPROTO_TCP)
   */
  Socket(family, type, protocol, id) {}

  /**
   * Initiates a connection to the given host on the specified port. If host is `nil`, it will
   * connect on to the current hostn specified on the socket.
   *
   * @param string host
   * @param int port
   * @param int? timeout: Defaults to 300,000ms (i.e. 300 seconds)
   * @returns bool
   */
  connect(host, port, timeout) {}

  /**
   * Binds this socket to the given port on the given host. If host is `nil` or not specified, it will connect
   * on to the current hostn specified on the socket.
   *
   * @param int port
   * @param string? host
   * @returns bool
   */
  bind(port, host) {}

  /**
   * Sends the specified message to the socket. When this methods accepts a file as a message,
   * the file is read and the resultant bytes of the file content is streamed to the socket.
   *
   * @param string|file|bytes|? message
   * @param int? flags: Not currently used.
   * @returns number greater than -1 if successful indicating the total number of bytes sent or -1 if it fails.
   */
  send(message, flags) {}

  /**
   * Receives bytes of the given length from the socket. If the length is not given, it default length of
   * -1 indicating that the total available data on the socket stream will be read.
   * If no data is available for read on the socket, the socket will wait to receive data or until the
   * `receive_timeout` which is also equal to the `SO_RCVTIMEO` setting of the socket has elapsed before or
   * until it has received the total number of bytes required (whichever comes first).
   *
   * @param int? length
   * @param int? flags: Not currently used.
   * @returns string
   */
  receive(length, flags) {}

  /**
   * Reads bytes of the given length from the socket. If the length is not given, it default length of
   * -1 indicating that the total available data on the socket stream will be read.
   *
   * > This method differs from `receive()` in that it does not check for a socket having data to
   * > read or not and will block until data of _length_ have been read or no more data is available for
   * > reading.
   *
   * @note Only use this function after a call to `receive()` has succeeded.
   *
   * @param int? length: Default value is `1024`
   * @returns string
   */
  read(length) {}

  /**
   * Listen for connections on a socket
   *
   * This method puts the socket in a state where it is willing to accept incoming connections and creates
   * a queue limit of `queue_length` for incoming connections. If a connection request arrives with
   * the queue full, the client may receive an error with an indication of `ECONNREFUSED`.
   * Alternatively, if the underlying protocol supports retransmission, the request may be ignored
   * so that retries may succeed.
   *
   * When the `queue_length` is omitted or set to -1, the method will use the default queue limit of
   * the current platform which is usually equal to `SOMAXCONN`.
   *
   * @note listen() call applies only to sockets of type `SOCK_STREAM` (which is the default)
   *
   * @param int? queue_length
   * @returns bool
   */
  listen(queue_length) {}

  /**
   * Accepts a connection on a socket
   *
   * This method extracts the first connection request on the queue of pending connections, creates a new socket
   * with the same properties of the current socket, and allocates a new file descriptor for the socket.  If no
   * pending connections are present on the queue, and the socket is not marked as non-blocking, accept() blocks
   * the caller until a connection is present.  If the socket is marked non-blocking and no pending connections
   * are present on the queue, accept() returns an error as described below.
   *
   * The accepted socket may not be used to accept more connections.
   * The original socket remains open.
   *
   * @returns Socket
   */
  accept() {}

  /**
   * Closes the socket.
   *
   * @returns bool
   */
  close() {}

  /**
   * The shutdown() call causes all or part of a full-duplex connection on the socket associated with
   * socket to be shut down.  If how is `SHUT_RD`, further receives will be disallowed.  If how is `SHUT_WR`,
   * further sends will be disallowed.  If how is `SHUT_RDWR`, further sends and receives will be disallowed.
   *
   * When _how_ is not specified, it defaults to `SHUT_RD`.
   *
   * @param int? how
   * @returns bool
   */
  shutdown(how) {}

  /**
   * Sets the options of the current socket.
   *
   * @note Only `SO_` variables are valid option types.
   *
   * @param int option
   * @param any value
   * @returns bool
   */
  set_option(option, value) {}

  /**
   * Gets the options set on the current socket
   *
   * @param int option
   * @returns any
   */
  get_option(option) {}

  /**
   * Sets if the socket should operate in blocking or non-blocking mode. `true` for blocking
   * (default) and `false` for non-blocking.
   *
   * @param bool mode
   */
  set_blocking(mode) {}

  /**
   * Returns a dictionary containing the address, ipv6, port and family of the current
   * socket or an empty dictionary if the socket information could not be retrieved.
   *
   * @returns dictionary
   */
  info() {}

}

/**
 * Returns ip and name information of a given address.
 *
 * @param number address
 * @param string? type: Default value is `http`
 * @param int? family: Default value is [AF_INET]
 * @returns dictionary
 */
def get_address_info(address, type, family) {}

/**
 * Returns a new instance of a Socket.
 *
 * @param number family
 * @param number? type
 * @param number? protocol
 * @returns Socket
 *
 * @example socket(AF_INET, SOCK_STREAM, IPPROTO_TCP)
 * @default
 */
def socket(family, type, protocol) {}
