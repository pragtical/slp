// Package net provides a portable interface for network I/O, including TCP/IP, UDP, domain name resolution, and Unix domain sockets.
package net // import "net"

// A Dialer contains options for connecting to an address.
type Dialer struct{}

  // Timeout is the maximum amount of time a dial will wait for a connect to complete. If Deadline is also set, it may fail earlier.
  Timeout time.Duration

  // Deadline is the absolute point in time after which dials will fail. If Timeout is set, it may fail earlier. Zero means no deadline, or dependent on the operating system as with the Timeout option.
  Deadline time.Time

  // LocalAddr is the local address to use when dialing an address. The address must be of a compatible type for the network being dialed. If nil, a local address is automatically chosen.
  LocalAddr Addr

  // DualStack previously enabled RFC 6555 Fast Fallback support, also known as "Happy Eyeballs", in which IPv4 is tried soon if IPv6 appears to be misconfigured and hanging.
  DualStack bool

  // FallbackDelay specifies the length of time to wait before spawning a RFC 6555 Fast Fallback connection.
  FallbackDelay time.Duration

  // KeepAlive specifies the interval between keep-alive probes for an active network connection.
  KeepAlive time.Duration

  // KeepAliveConfig specifies the keep-alive probe configuration for an active network connection, when supported by the protocol and operating system.
  KeepAliveConfig KeepAliveConfig

  // Resolver optionally specifies an alternate resolver to use.
  Resolver *Resolver

  // Cancel is an optional channel whose closure indicates that the dial should be canceled. Not all types of dials support cancellation.
  Cancel <-chan struct{}

  // If Control is not nil, it is called after creating the network connection but before actually dialing.
  Control func(network, address string, c syscall.RawConn) error

  // If ControlContext is not nil, it is called after creating the network connection but before actually dialing.
  ControlContext func(ctx context.Context, network, address string, c syscall.RawConn) error

  // MultipathTCP reports whether MPTCP will be used.
  func (v Dialer) MultipathTCP() bool

  // SetMultipathTCP directs the [Dial] methods to use, or not use, MPTCP, if supported by the operating system. This method overrides the system default and the GODEBUG=multipathtcp=... setting if any.
  func (v Dialer) SetMultipathTCP(use bool)

  // Dial connects to the address on the named network.
  func (v Dialer) Dial(network, address string) (Conn, error)

  // DialContext connects to the address on the named network using the provided context.
  func (v Dialer) DialContext(ctx context.Context, network, address string) (Conn, error)

  // DialTCP acts like Dial for TCP networks using the provided context.
  func (v Dialer) DialTCP(ctx context.Context, network string, laddr netip.AddrPort, raddr netip.AddrPort) (*TCPConn, error)

  // DialUDP acts like Dial for UDP networks using the provided context.
  func (v Dialer) DialUDP(ctx context.Context, network string, laddr netip.AddrPort, raddr netip.AddrPort) (*UDPConn, error)

  // DialIP acts like Dial for IP networks using the provided context.
  func (v Dialer) DialIP(ctx context.Context, network string, laddr netip.Addr, raddr netip.Addr) (*IPConn, error)

  // DialUnix acts like Dial for Unix networks using the provided context.
  func (v Dialer) DialUnix(ctx context.Context, network string, laddr *UnixAddr, raddr *UnixAddr) (*UnixConn, error)

// Dial connects to the address on the named network.
func Dial(network, address string) (Conn, error)

// DialTimeout acts like [Dial] but takes a timeout.
func DialTimeout(network, address string, timeout time.Duration) (Conn, error)

// ListenConfig contains options for listening to an address.
type ListenConfig struct{}

  // If Control is not nil, it is called after creating the network connection but before binding it to the operating system.
  Control func(network, address string, c syscall.RawConn) error

  // KeepAlive specifies the keep-alive period for network connections accepted by this listener.
  KeepAlive time.Duration

  // KeepAliveConfig specifies the keep-alive probe configuration for an active network connection, when supported by the protocol and operating system.
  KeepAliveConfig KeepAliveConfig

  // MultipathTCP reports whether MPTCP will be used.
  func (v ListenConfig) MultipathTCP() bool

  // SetMultipathTCP directs the [Listen] method to use, or not use, MPTCP, if supported by the operating system. This method overrides the system default and the GODEBUG=multipathtcp=... setting if any.
  func (v ListenConfig) SetMultipathTCP(use bool)

  // Listen announces on the local network address.
  func (v ListenConfig) Listen(ctx context.Context, network, address string) (Listener, error)

  // ListenPacket announces on the local network address.
  func (v ListenConfig) ListenPacket(ctx context.Context, network, address string) (PacketConn, error)

// Listen announces on the local network address.
func Listen(network, address string) (Listener, error)

// ListenPacket announces on the local network address.
func ListenPacket(network, address string) (PacketConn, error)

// An SRV represents a single DNS SRV record.
type SRV struct{}

  // Target recorded by `SRV`. Access this field on the net package’s `SRV` value.
  Target string

  // Transport port number paired with the address.
  Port uint16

  // Priority recorded by `SRV`. Access this field on the net package’s `SRV` value.
  Priority uint16

  // Weight recorded by `SRV`. Access this field on the net package’s `SRV` value.
  Weight uint16

// An MX represents a single DNS MX record.
type MX struct{}

  // Host recorded by `MX`. Access this field on the net package’s `MX` value.
  Host string

  // Pref recorded by `MX`. Access this field on the net package’s `MX` value.
  Pref uint16

// An NS represents a single DNS NS record.
type NS struct{}

  // Host recorded by `NS`. Access this field on the net package’s `NS` value.
  Host string

// FileConn returns a copy of the network connection corresponding to the open file f. It is the caller's responsibility to close f when finished. Closing c does not affect f, and closing f does not affect c.
func FileConn(f *os.File) (c Conn, err error)

// FileListener returns a copy of the network listener corresponding to the open file f. It is the caller's responsibility to close ln when finished. Closing ln does not affect f, and closing f does not affect ln.
func FileListener(f *os.File) (ln Listener, err error)

// FilePacketConn returns a copy of the packet network connection corresponding to the open file f. It is the caller's responsibility to close f when finished. Closing c does not affect f, and closing f does not affect c.
func FilePacketConn(f *os.File) (c PacketConn, err error)

// Interface represents a mapping between network interface name and index. It also represents network interface facility information.
type Interface struct{}

  // positive integer that starts at one, zero is never used
  Index int

  // maximum transmission unit
  MTU int

  // e.g., "en0", "lo0", "eth0.100"; may be the empty string
  Name string

  // IEEE MAC-48, EUI-48 and EUI-64 form
  HardwareAddr HardwareAddr

  // e.g., FlagUp, FlagLoopback, FlagMulticast
  Flags Flags

  // Addrs returns a list of unicast interface addresses for a specific interface.
  func (v Interface) Addrs() ([]Addr, error)

  // MulticastAddrs returns a list of multicast, joined group addresses for a specific interface.
  func (v Interface) MulticastAddrs() ([]Addr, error)

// Read the current configuration flags.
type Flags struct{}

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v Flags) String() string

// interface is administratively up
const FlagUp Flags

// interface supports broadcast access capability
const FlagBroadcast Flags

// interface is a loopback interface
const FlagLoopback Flags

// interface belongs to a point-to-point link
const FlagPointToPoint Flags

// interface supports multicast access capability
const FlagMulticast Flags

// interface is in running state
const FlagRunning Flags

// Interfaces returns a list of the system's network interfaces.
func Interfaces() ([]Interface, error)

// InterfaceAddrs returns a list of the system's unicast interface addresses.
func InterfaceAddrs() ([]Addr, error)

// InterfaceByIndex returns the interface specified by index.
func InterfaceByIndex(index int) (*Interface, error)

// InterfaceByName returns the interface specified by name.
func InterfaceByName(name string) (*Interface, error)

// IP address lengths (bytes).
const IPv4len

// IP address lengths (bytes).
const IPv6len

// An IP is a single IP address, a slice of bytes. Functions in this package accept either 4-byte (IPv4) or 16-byte (IPv6) slices as input.
type IP struct{}

  // IsUnspecified reports whether ip is an unspecified address, either the IPv4 address "0.0.0.0" or the IPv6 address "::".
  func (v IP) IsUnspecified() bool

  // IsLoopback reports whether ip is a loopback address.
  func (v IP) IsLoopback() bool

  // IsPrivate reports whether ip is a private address, according to RFC 1918 (IPv4 addresses) and RFC 4193 (IPv6 addresses). That is, it reports whether ip is in 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16, or fc00::/7.
  func (v IP) IsPrivate() bool

  // IsMulticast reports whether ip is a multicast address.
  func (v IP) IsMulticast() bool

  // IsInterfaceLocalMulticast reports whether ip is an interface-local multicast address.
  func (v IP) IsInterfaceLocalMulticast() bool

  // IsLinkLocalMulticast reports whether ip is a link-local multicast address.
  func (v IP) IsLinkLocalMulticast() bool

  // IsLinkLocalUnicast reports whether ip is a link-local unicast address.
  func (v IP) IsLinkLocalUnicast() bool

  // IsGlobalUnicast reports whether ip is a global unicast address.
  func (v IP) IsGlobalUnicast() bool

  // To4 converts the IPv4 address ip to a 4-byte representation. If ip is not an IPv4 address, To4 returns nil.
  func (v IP) To4() IP

  // To16 converts the IP address ip to a 16-byte representation. If ip is not an IP address (it is the wrong length), To16 returns nil.
  func (v IP) To16() IP

  // DefaultMask returns the default IP mask for the IP address ip. Only IPv4 addresses have default masks; DefaultMask returns nil if ip is not a valid IPv4 address.
  func (v IP) DefaultMask() IPMask

  // Mask returns the result of masking the IP address ip with mask.
  func (v IP) Mask(mask IPMask) IP

  // String returns the string form of the IP address ip. It returns one of 4 forms: - "<nil>", if ip has length 0 - dotted decimal ("192.0.2.1"), if ip is an IPv4 or IP4-mapped IPv6 address - IPv6 conforming to RFC 5952 ("2001:db8::1"), if ip is a valid IPv6 address - the hexadecimal form of ip, without punctuation, if no other cases apply
  func (v IP) String() string

  // AppendText implements the [encoding.TextAppender] interface. The encoding is the same as returned by [IP.String], with one exception: When len(ip) is zero, it appends nothing.
  func (v IP) AppendText(b []byte) ([]byte, error)

  // MarshalText implements the [encoding.TextMarshaler] interface. The encoding is the same as returned by [IP.String], with one exception: When len(ip) is zero, it returns an empty slice.
  func (v IP) MarshalText() ([]byte, error)

  // UnmarshalText implements the [encoding.TextUnmarshaler] interface. The IP address is expected in a form accepted by [ParseIP].
  func (v IP) UnmarshalText(text []byte) error

  // Equal reports whether ip and x are the same IP address. An IPv4 address and that same address in IPv6 form are considered to be equal.
  func (v IP) Equal(x IP) bool

// An IPMask is a bitmask that can be used to manipulate IP addresses for IP addressing and routing.
type IPMask struct{}

  // Size returns the number of leading ones and total bits in the mask. If the mask is not in the canonical form--ones followed by zeros--then Size returns 0, 0.
  func (v IPMask) Size() (ones, bits int)

  // String returns the hexadecimal form of m, with no punctuation.
  func (v IPMask) String() string

// An IPNet represents an IP network.
type IPNet struct{}

  // network number
  IP IP

  // network mask
  Mask IPMask

  // Contains reports whether the network includes ip.
  func (v IPNet) Contains(ip IP) bool

  // Network returns the address's network name, "ip+net".
  func (v IPNet) Network() string

  // String returns the CIDR notation of n like "192.0.2.0/24" or "2001:db8::/48" as defined in RFC 4632 and RFC 4291. If the mask is not in the canonical form, it returns the string which consists of an IP address, followed by a slash character and a mask expressed as hexadecimal form with no punctuation like "198.51.100.0/c000ff00".
  func (v IPNet) String() string

// IPv4 returns the IP address (in 16-byte form) of the IPv4 address a.b.c.d.
func IPv4(a, b, c, d byte) IP

// IPv4Mask returns the IP mask (in 4-byte form) of the IPv4 mask a.b.c.d.
func IPv4Mask(a, b, c, d byte) IPMask

// CIDRMask returns an [IPMask] consisting of 'ones' 1 bits followed by 0s up to a total length of 'bits' bits. For a mask of this form, CIDRMask is the inverse of [IPMask.Size].
func CIDRMask(ones, bits int) IPMask

// limited broadcast
var IPv4bcast

// all systems
var IPv4allsys

// all routers
var IPv4allrouter

// all zeros
var IPv4zero

// Well-known IPv6 addresses
var IPv6zero

// Well-known IPv6 addresses
var IPv6unspecified

// Well-known IPv6 addresses
var IPv6loopback

// Well-known IPv6 addresses
var IPv6interfacelocalallnodes

// Well-known IPv6 addresses
var IPv6linklocalallnodes

// Well-known IPv6 addresses
var IPv6linklocalallrouters

// ParseIP parses s as an IP address, returning the result. The string s can be in IPv4 dotted decimal ("192.0.2.1"), IPv6 ("2001:db8::68"), or IPv4-mapped IPv6 ("::ffff:192.0.2.1") form. If s is not a valid textual representation of an IP address, ParseIP returns nil. The returned address is always 16 bytes, IPv4 addresses are returned in IPv4-mapped IPv6 form.
func ParseIP(s string) IP

// ParseCIDR parses s as a CIDR notation IP address and prefix length, like "192.0.2.0/24" or "2001:db8::/32", as defined in RFC 4632 and RFC 4291.
func ParseCIDR(s string) (IP, *IPNet, error)

// IPAddr represents the address of an IP end point.
type IPAddr struct{}

  // IP recorded by `IPAddr`. Access this field on the net package’s `IPAddr` value.
  IP IP

  // IPv6 scoped addressing zone
  Zone string

  // Network returns the address's network name, "ip".
  func (v IPAddr) Network() string

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v IPAddr) String() string

// ResolveIPAddr returns an address of IP end point.
func ResolveIPAddr(network, address string) (*IPAddr, error)

// IPConn is the implementation of the [Conn] and [PacketConn] interfaces for IP network connections.
type IPConn struct{}

  // SyscallConn returns a raw network connection. This implements the [syscall.Conn] interface.
  func (v IPConn) SyscallConn() (syscall.RawConn, error)

  // ReadFromIP acts like ReadFrom but returns an IPAddr.
  func (v IPConn) ReadFromIP(b []byte) (int, *IPAddr, error)

  // ReadFrom implements the [PacketConn] ReadFrom method.
  func (v IPConn) ReadFrom(b []byte) (int, Addr, error)

  // ReadMsgIP reads a message from c, copying the payload into b and the associated out-of-band data into oob. It returns the number of bytes copied into b, the number of bytes copied into oob, the flags that were set on the message and the source address of the message.
  func (v IPConn) ReadMsgIP(b, oob []byte) (n, oobn, flags int, addr *IPAddr, err error)

  // WriteToIP acts like [IPConn.WriteTo] but takes an [IPAddr].
  func (v IPConn) WriteToIP(b []byte, addr *IPAddr) (int, error)

  // WriteTo implements the [PacketConn] WriteTo method.
  func (v IPConn) WriteTo(b []byte, addr Addr) (int, error)

  // WriteMsgIP writes a message to addr via c, copying the payload from b and the associated out-of-band data from oob. It returns the number of payload and out-of-band bytes written.
  func (v IPConn) WriteMsgIP(b, oob []byte, addr *IPAddr) (n, oobn int, err error)

// DialIP acts like [Dial] for IP networks.
func DialIP(network string, laddr, raddr *IPAddr) (*IPConn, error)

// ListenIP acts like [ListenPacket] for IP networks.
func ListenIP(network string, laddr *IPAddr) (*IPConn, error)

// SplitHostPort splits a network address of the form "host:port", "host%zone:port", "[host]:port" or "[host%zone]:port" into host or host%zone and port.
func SplitHostPort(hostport string) (host, port string, err error)

// JoinHostPort combines host and port into a network address of the form "host:port". If host contains a colon, as found in literal IPv6 addresses, then JoinHostPort returns "[host]:port".
func JoinHostPort(host, port string) string

// DefaultResolver is the resolver used by the package-level Lookup functions and by Dialers without a specified Resolver.
var DefaultResolver

// A Resolver looks up names and numbers.
type Resolver struct{}

  // PreferGo controls whether Go's built-in DNS resolver is preferred on platforms where it's available. It is equivalent to setting GODEBUG=netdns=go, but scoped to just this resolver.
  PreferGo bool

  // StrictErrors controls the behavior of temporary errors (including timeout, socket errors, and SERVFAIL) when using Go's built-in resolver. For a query composed of multiple sub-queries (such as an A+AAAA address lookup, or walking the DNS search list), this option causes such errors to abort the whole query instead of returning a partial result. This is not enabled by default because it may affect compatibility with resolvers that process AAAA queries incorrectly.
  StrictErrors bool

  // Dial optionally specifies an alternate dialer for use by Go's built-in DNS resolver to make TCP and UDP connections to DNS services. The host in the address parameter will always be a literal IP address and not a host name, and the port in the address parameter will be a literal port number and not a service name. If the Conn returned is also a PacketConn, sent and received DNS messages must adhere to RFC 1035 section 4.2.1, "UDP usage". Otherwise, DNS messages transmitted over Conn must adhere to RFC 7766 section 5, "Transport Protocol Selection". If nil, the default dialer is used.
  Dial func(ctx context.Context, network, address string) (Conn, error)

  // LookupHost looks up the given host using the local resolver. It returns a slice of that host's addresses.
  func (v Resolver) LookupHost(ctx context.Context, host string) (addrs []string, err error)

  // LookupIPAddr looks up host using the local resolver. It returns a slice of that host's IPv4 and IPv6 addresses.
  func (v Resolver) LookupIPAddr(ctx context.Context, host string) ([]IPAddr, error)

  // LookupIP looks up host for the given network using the local resolver. It returns a slice of that host's IP addresses of the type specified by network. network must be one of "ip", "ip4" or "ip6".
  func (v Resolver) LookupIP(ctx context.Context, network, host string) ([]IP, error)

  // LookupNetIP looks up host using the local resolver. It returns a slice of that host's IP addresses of the type specified by network. The network must be one of "ip", "ip4" or "ip6".
  func (v Resolver) LookupNetIP(ctx context.Context, network, host string) ([]netip.Addr, error)

  // LookupPort looks up the port for the given network and service.
  func (v Resolver) LookupPort(ctx context.Context, network, service string) (port int, err error)

  // LookupCNAME returns the canonical name for the given host. Callers that do not care about the canonical name can call [LookupHost] or [LookupIP] directly; both take care of resolving the canonical name as part of the lookup.
  func (v Resolver) LookupCNAME(ctx context.Context, host string) (string, error)

  // LookupSRV tries to resolve an [SRV] query of the given service, protocol, and domain name. The proto is "tcp" or "udp". The returned records are sorted by priority and randomized by weight within a priority.
  func (v Resolver) LookupSRV(ctx context.Context, service, proto, name string) (string, []*SRV, error)

  // LookupMX returns the DNS MX records for the given domain name sorted by preference.
  func (v Resolver) LookupMX(ctx context.Context, name string) ([]*MX, error)

  // LookupNS returns the DNS NS records for the given domain name.
  func (v Resolver) LookupNS(ctx context.Context, name string) ([]*NS, error)

  // LookupTXT returns the DNS TXT records for the given domain name.
  func (v Resolver) LookupTXT(ctx context.Context, name string) ([]string, error)

  // LookupAddr performs a reverse lookup for the given address, returning a list of names mapping to that address.
  func (v Resolver) LookupAddr(ctx context.Context, addr string) ([]string, error)

// LookupHost looks up the given host using the local resolver. It returns a slice of that host's addresses.
func LookupHost(host string) (addrs []string, err error)

// LookupIP looks up host using the local resolver. It returns a slice of that host's IPv4 and IPv6 addresses.
func LookupIP(host string) ([]IP, error)

// LookupPort looks up the port for the given network and service.
func LookupPort(network, service string) (port int, err error)

// LookupCNAME returns the canonical name for the given host. Callers that do not care about the canonical name can call [LookupHost] or [LookupIP] directly; both take care of resolving the canonical name as part of the lookup.
func LookupCNAME(host string) (cname string, err error)

// LookupSRV tries to resolve an [SRV] query of the given service, protocol, and domain name. The proto is "tcp" or "udp". The returned records are sorted by priority and randomized by weight within a priority.
func LookupSRV(service, proto, name string) (cname string, addrs []*SRV, err error)

// LookupMX returns the DNS MX records for the given domain name sorted by preference.
func LookupMX(name string) ([]*MX, error)

// LookupNS returns the DNS NS records for the given domain name.
func LookupNS(name string) ([]*NS, error)

// LookupTXT returns the DNS TXT records for the given domain name.
func LookupTXT(name string) ([]string, error)

// LookupAddr performs a reverse lookup for the given address, returning a list of names mapping to that address.
func LookupAddr(addr string) (names []string, err error)

// A HardwareAddr represents a physical hardware address.
type HardwareAddr struct{}

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v HardwareAddr) String() string

// ParseMAC parses s as an IEEE 802 MAC-48, EUI-48, EUI-64, or a 20-octet IP over InfiniBand link-layer address using one of the following formats:
func ParseMAC(s string) (hw HardwareAddr, err error)

// Addr represents a network end point address.
type Addr struct{}

  // name of the network (for example, "tcp", "udp")
  func (v Addr) Network() string

  // string form of address (for example, "192.0.2.1:25", "[2001:db8::1]:80")
  func (v Addr) String() string

// Conn is a generic stream-oriented network connection.
type Conn struct{}

  // Read reads data from the connection. Read can be made to time out and return an error after a fixed time limit; see SetDeadline and SetReadDeadline.
  func (v Conn) Read(b []byte) (n int, err error)

  // Write writes data to the connection. Write can be made to time out and return an error after a fixed time limit; see SetDeadline and SetWriteDeadline.
  func (v Conn) Write(b []byte) (n int, err error)

  // Close closes the connection. Any blocked Read or Write operations will be unblocked and return errors. Close may or may not block until any buffered data is sent; for TCP connections see [*TCPConn.SetLinger].
  func (v Conn) Close() error

  // LocalAddr returns the local network address, if known.
  func (v Conn) LocalAddr() Addr

  // RemoteAddr returns the remote network address, if known.
  func (v Conn) RemoteAddr() Addr

  // SetDeadline sets the read and write deadlines associated with the connection. It is equivalent to calling both SetReadDeadline and SetWriteDeadline.
  func (v Conn) SetDeadline(t time.Time) error

  // SetReadDeadline sets the deadline for future Read calls and any currently-blocked Read call. A zero value for t means Read will not time out.
  func (v Conn) SetReadDeadline(t time.Time) error

  // SetWriteDeadline sets the deadline for future Write calls and any currently-blocked Write call. Even if write times out, it may return n > 0, indicating that some of the data was successfully written. A zero value for t means Write will not time out.
  func (v Conn) SetWriteDeadline(t time.Time) error

// PacketConn is a generic packet-oriented network connection.
type PacketConn struct{}

  // ReadFrom reads a packet from the connection, copying the payload into p. It returns the number of bytes copied into p and the return address that was on the packet. It returns the number of bytes read (0 <= n <= len(p)) and any error encountered. Callers should always process the n > 0 bytes returned before considering the error err. ReadFrom can be made to time out and return an error after a fixed time limit; see SetDeadline and SetReadDeadline.
  func (v PacketConn) ReadFrom(p []byte) (n int, addr Addr, err error)

  // WriteTo writes a packet with payload p to addr. WriteTo can be made to time out and return an Error after a fixed time limit; see SetDeadline and SetWriteDeadline. On packet-oriented connections, write timeouts are rare.
  func (v PacketConn) WriteTo(p []byte, addr Addr) (n int, err error)

  // Close closes the connection. Any blocked ReadFrom or WriteTo operations will be unblocked and return errors.
  func (v PacketConn) Close() error

  // LocalAddr returns the local network address, if known.
  func (v PacketConn) LocalAddr() Addr

  // SetDeadline sets the read and write deadlines associated with the connection. It is equivalent to calling both SetReadDeadline and SetWriteDeadline.
  func (v PacketConn) SetDeadline(t time.Time) error

  // SetReadDeadline sets the deadline for future ReadFrom calls and any currently-blocked ReadFrom call. A zero value for t means ReadFrom will not time out.
  func (v PacketConn) SetReadDeadline(t time.Time) error

  // SetWriteDeadline sets the deadline for future WriteTo calls and any currently-blocked WriteTo call. Even if write times out, it may return n > 0, indicating that some of the data was successfully written. A zero value for t means WriteTo will not time out.
  func (v PacketConn) SetWriteDeadline(t time.Time) error

// A Listener is a generic network listener for stream-oriented protocols.
type Listener struct{}

  // Accept waits for and returns the next connection to the listener.
  func (v Listener) Accept() (Conn, error)

  // Close closes the listener. Any blocked Accept operations will be unblocked and return errors.
  func (v Listener) Close() error

  // Addr returns the listener's network address.
  func (v Listener) Addr() Addr

// An Error represents a network error.
type Error struct{}

  // Is the error a timeout?
  func (v Error) Timeout() bool

  // Deprecated: Temporary errors are not well-defined. Most "temporary" errors are timeouts, and the few exceptions are surprising. Do not use this method.
  func (v Error) Temporary() bool

// Various errors contained in OpError.
var ErrWriteToConnected

// OpError is the error type usually returned by functions in the net package. It describes the operation, network type, and address of an error.
type OpError struct{}

  // Op is the operation which caused the error, such as "read" or "write".
  Op string

  // Net is the network type on which this error occurred, such as "tcp" or "udp6".
  Net string

  // For operations involving a remote network connection, like Dial, Read, or Write, Source is the corresponding local network address.
  Source Addr

  // Addr is the network address for which this error occurred. For local operations, like Listen or SetDeadline, Addr is the address of the local endpoint being manipulated. For operations involving a remote network connection, like Dial, Read, or Write, Addr is the remote address of that connection.
  Addr Addr

  // Err is the error that occurred during the operation. The Error method panics if the error is nil.
  Err error

  // Expose the underlying error to `errors.Is` and `errors.As`.
  func (v OpError) Unwrap() error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v OpError) Error() string

  // Test whether a timeout caused this network error.
  func (v OpError) Timeout() bool

  // Report a potentially transient network failure. Prefer checking for the specific
  // condition before retrying.
  func (v OpError) Temporary() bool

// A ParseError is the error type of literal network address parsers.
type ParseError struct{}

  // Type is the type of string that was expected, such as "IP address", "CIDR address".
  Type string

  // Text is the malformed text string.
  Text string

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v ParseError) Error() string

  // Test whether a timeout caused this network error.
  func (v ParseError) Timeout() bool

  // Report a potentially transient network failure. Prefer checking for the specific
  // condition before retrying.
  func (v ParseError) Temporary() bool

// Address or network selection failure. Check the endpoint and network type before
// retrying the operation.
type AddrError struct{}

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err string

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr string

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v AddrError) Error() string

  // Test whether a timeout caused this network error.
  func (v AddrError) Timeout() bool

  // Report a potentially transient network failure. Prefer checking for the specific
  // condition before retrying.
  func (v AddrError) Temporary() bool

// Address or network selection failure. Check the endpoint and network type before
// retrying the operation.
type UnknownNetworkError struct{}

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v UnknownNetworkError) Error() string

  // Test whether a timeout caused this network error.
  func (v UnknownNetworkError) Timeout() bool

  // Report a potentially transient network failure. Prefer checking for the specific
  // condition before retrying.
  func (v UnknownNetworkError) Temporary() bool

// Address or network selection failure. Check the endpoint and network type before
// retrying the operation.
type InvalidAddrError struct{}

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v InvalidAddrError) Error() string

  // Test whether a timeout caused this network error.
  func (v InvalidAddrError) Timeout() bool

  // Report a potentially transient network failure. Prefer checking for the specific
  // condition before retrying.
  func (v InvalidAddrError) Temporary() bool

// DNSConfigError represents an error reading the machine's DNS configuration. (No longer used; kept for compatibility.)
type DNSConfigError struct{}

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Expose the underlying error to `errors.Is` and `errors.As`.
  func (v DNSConfigError) Unwrap() error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v DNSConfigError) Error() string

  // Test whether a timeout caused this network error.
  func (v DNSConfigError) Timeout() bool

  // Report a potentially transient network failure. Prefer checking for the specific
  // condition before retrying.
  func (v DNSConfigError) Temporary() bool

// DNSError represents a DNS lookup error.
type DNSError struct{}

  // error returned by the [DNSError.Unwrap] method, might be nil
  UnwrapErr error

  // description of the error
  Err string

  // name looked for
  Name string

  // server used
  Server string

  // if true, timed out; not all timeouts set this
  IsTimeout bool

  // if true, error is temporary; not all errors set this
  IsTemporary bool

  // IsNotFound is set to true when the requested name does not contain any records of the requested type (data not found), or the name itself was not found (NXDOMAIN).
  IsNotFound bool

  // Unwrap returns e.UnwrapErr.
  func (v DNSError) Unwrap() error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v DNSError) Error() string

  // Timeout reports whether the DNS lookup is known to have timed out. This is not always known; a DNS lookup may fail due to a timeout and return a [DNSError] for which Timeout returns false.
  func (v DNSError) Timeout() bool

  // Temporary reports whether the DNS error is known to be temporary. This is not always known; a DNS lookup may fail due to a temporary error and return a [DNSError] for which Temporary returns false.
  func (v DNSError) Temporary() bool

// ErrClosed is the error returned by an I/O call on a network connection that has already been closed, or that is closed by another goroutine before the I/O is completed. This may be wrapped in another error, and should normally be tested using errors.Is(err, net.ErrClosed).
var ErrClosed error

// Buffers contains zero or more runs of bytes to write.
type Buffers struct{}

  // WriteTo writes contents of the buffers to w.
  func (v Buffers) WriteTo(w io.Writer) (n int64, err error)

  // Read from the buffers.
  func (v Buffers) Read(p []byte) (n int, err error)

// Pipe creates a synchronous, in-memory, full duplex network connection; both ends implement the [Conn] interface. Reads on one end are matched with writes on the other, copying data directly between the two; there is no internal buffering.
func Pipe() (Conn, Conn)

// TCPAddr represents the address of a TCP end point.
type TCPAddr struct{}

  // IP recorded by `TCPAddr`. Access this field on the net package’s `TCPAddr` value.
  IP IP

  // Transport port number paired with the address.
  Port int

  // IPv6 scoped addressing zone
  Zone string

  // AddrPort returns the [TCPAddr] a as a [netip.AddrPort].
  func (v TCPAddr) AddrPort() netip.AddrPort

  // Network returns the address's network name, "tcp".
  func (v TCPAddr) Network() string

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v TCPAddr) String() string

// ResolveTCPAddr returns an address of TCP end point.
func ResolveTCPAddr(network, address string) (*TCPAddr, error)

// TCPAddrFromAddrPort returns addr as a [TCPAddr]. If addr.IsValid() is false, then the returned TCPAddr will contain a nil IP field, indicating an address family-agnostic unspecified address.
func TCPAddrFromAddrPort(addr netip.AddrPort) *TCPAddr

// TCPConn is an implementation of the [Conn] interface for TCP network connections.
type TCPConn struct{}

  // SyscallConn returns a raw network connection. This implements the [syscall.Conn] interface.
  func (v TCPConn) SyscallConn() (syscall.RawConn, error)

  // ReadFrom implements the [io.ReaderFrom] ReadFrom method.
  func (v TCPConn) ReadFrom(r io.Reader) (int64, error)

  // WriteTo implements the io.WriterTo WriteTo method.
  func (v TCPConn) WriteTo(w io.Writer) (int64, error)

  // CloseRead shuts down the reading side of the TCP connection. Most callers should just use Close.
  func (v TCPConn) CloseRead() error

  // CloseWrite shuts down the writing side of the TCP connection. Most callers should just use Close.
  func (v TCPConn) CloseWrite() error

  // SetLinger sets the behavior of Close on a connection which still has data waiting to be sent or to be acknowledged.
  func (v TCPConn) SetLinger(sec int) error

  // SetKeepAlive sets whether the operating system should send keep-alive messages on the connection.
  func (v TCPConn) SetKeepAlive(keepalive bool) error

  // SetKeepAlivePeriod sets the duration the connection needs to remain idle before TCP starts sending keepalive probes.
  func (v TCPConn) SetKeepAlivePeriod(d time.Duration) error

  // SetNoDelay controls whether the operating system should delay packet transmission in hopes of sending fewer packets (Nagle's algorithm). The default is true (no delay), meaning that data is sent as soon as possible after a Write.
  func (v TCPConn) SetNoDelay(noDelay bool) error

  // MultipathTCP reports whether the ongoing connection is using MPTCP.
  func (v TCPConn) MultipathTCP() (bool, error)

  // SetKeepAliveConfig configures keep-alive messages sent by the operating system.
  func (v TCPConn) SetKeepAliveConfig(config KeepAliveConfig) error

// KeepAliveConfig contains TCP keep-alive options.
type KeepAliveConfig struct{}

  // If Enable is true, keep-alive probes are enabled.
  Enable bool

  // Idle is the time that the connection must be idle before the first keep-alive probe is sent. If zero, a default value of 15 seconds is used.
  Idle time.Duration

  // Interval is the time between keep-alive probes. If zero, a default value of 15 seconds is used.
  Interval time.Duration

  // Count is the maximum number of keep-alive probes that can go unanswered before dropping a connection. If zero, a default value of 9 is used.
  Count int

// DialTCP acts like [Dial] for TCP networks.
func DialTCP(network string, laddr, raddr *TCPAddr) (*TCPConn, error)

// TCPListener is a TCP network listener. Clients should typically use variables of type [Listener] instead of assuming TCP.
type TCPListener struct{}

  // SyscallConn returns a raw network connection. This implements the [syscall.Conn] interface.
  func (v TCPListener) SyscallConn() (syscall.RawConn, error)

  // AcceptTCP accepts the next incoming call and returns the new connection.
  func (v TCPListener) AcceptTCP() (*TCPConn, error)

  // Accept implements the Accept method in the [Listener] interface; it waits for the next call and returns a generic [Conn].
  func (v TCPListener) Accept() (Conn, error)

  // Close stops listening on the TCP address. Already Accepted connections are not closed.
  func (v TCPListener) Close() error

  // Addr returns the listener's network address, a [*TCPAddr]. The Addr returned is shared by all invocations of Addr, so do not modify it.
  func (v TCPListener) Addr() Addr

  // SetDeadline sets the deadline associated with the listener. A zero time value disables the deadline.
  func (v TCPListener) SetDeadline(t time.Time) error

  // File returns a copy of the underlying [os.File]. It is the caller's responsibility to close f when finished. Closing l does not affect f, and closing f does not affect l.
  func (v TCPListener) File() (f *os.File, err error)

// ListenTCP acts like [Listen] for TCP networks.
func ListenTCP(network string, laddr *TCPAddr) (*TCPListener, error)

// UDPAddr represents the address of a UDP end point.
type UDPAddr struct{}

  // IP recorded by `UDPAddr`. Access this field on the net package’s `UDPAddr` value.
  IP IP

  // Transport port number paired with the address.
  Port int

  // IPv6 scoped addressing zone
  Zone string

  // AddrPort returns the [UDPAddr] a as a [netip.AddrPort].
  func (v UDPAddr) AddrPort() netip.AddrPort

  // Network returns the address's network name, "udp".
  func (v UDPAddr) Network() string

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v UDPAddr) String() string

// ResolveUDPAddr returns an address of UDP end point.
func ResolveUDPAddr(network, address string) (*UDPAddr, error)

// UDPAddrFromAddrPort returns addr as a [UDPAddr]. If addr.IsValid() is false, then the returned UDPAddr will contain a nil IP field, indicating an address family-agnostic unspecified address.
func UDPAddrFromAddrPort(addr netip.AddrPort) *UDPAddr

// UDPConn is the implementation of the [Conn] and [PacketConn] interfaces for UDP network connections.
type UDPConn struct{}

  // SyscallConn returns a raw network connection. This implements the [syscall.Conn] interface.
  func (v UDPConn) SyscallConn() (syscall.RawConn, error)

  // ReadFromUDP acts like [UDPConn.ReadFrom] but returns a UDPAddr.
  func (v UDPConn) ReadFromUDP(b []byte) (n int, addr *UDPAddr, err error)

  // ReadFrom implements the [PacketConn] ReadFrom method.
  func (v UDPConn) ReadFrom(b []byte) (int, Addr, error)

  // ReadFromUDPAddrPort acts like ReadFrom but returns a [netip.AddrPort].
  func (v UDPConn) ReadFromUDPAddrPort(b []byte) (n int, addr netip.AddrPort, err error)

  // ReadMsgUDP reads a message from c, copying the payload into b and the associated out-of-band data into oob. It returns the number of bytes copied into b, the number of bytes copied into oob, the flags that were set on the message and the source address of the message.
  func (v UDPConn) ReadMsgUDP(b, oob []byte) (n, oobn, flags int, addr *UDPAddr, err error)

  // ReadMsgUDPAddrPort is like [UDPConn.ReadMsgUDP] but returns an [netip.AddrPort] instead of a [UDPAddr].
  func (v UDPConn) ReadMsgUDPAddrPort(b, oob []byte) (n, oobn, flags int, addr netip.AddrPort, err error)

  // WriteToUDP acts like [UDPConn.WriteTo] but takes a [UDPAddr].
  func (v UDPConn) WriteToUDP(b []byte, addr *UDPAddr) (int, error)

  // WriteToUDPAddrPort acts like [UDPConn.WriteTo] but takes a [netip.AddrPort].
  func (v UDPConn) WriteToUDPAddrPort(b []byte, addr netip.AddrPort) (int, error)

  // WriteTo implements the [PacketConn] WriteTo method.
  func (v UDPConn) WriteTo(b []byte, addr Addr) (int, error)

  // WriteMsgUDP writes a message to addr via c if c isn't connected, or to c's remote address if c is connected (in which case addr must be nil). The payload is copied from b and the associated out-of-band data is copied from oob. It returns the number of payload and out-of-band bytes written.
  func (v UDPConn) WriteMsgUDP(b, oob []byte, addr *UDPAddr) (n, oobn int, err error)

  // WriteMsgUDPAddrPort is like [UDPConn.WriteMsgUDP] but takes a [netip.AddrPort] instead of a [UDPAddr].
  func (v UDPConn) WriteMsgUDPAddrPort(b, oob []byte, addr netip.AddrPort) (n, oobn int, err error)

// DialUDP acts like [Dial] for UDP networks.
func DialUDP(network string, laddr, raddr *UDPAddr) (*UDPConn, error)

// ListenUDP acts like [ListenPacket] for UDP networks.
func ListenUDP(network string, laddr *UDPAddr) (*UDPConn, error)

// ListenMulticastUDP acts like [ListenPacket] for UDP networks but takes a group address on a specific network interface.
func ListenMulticastUDP(network string, ifi *Interface, gaddr *UDPAddr) (*UDPConn, error)

// UnixAddr represents the address of a Unix domain socket end point.
type UnixAddr struct{}

  // Name recorded by `UnixAddr`. Access this field on the net package’s `UnixAddr` value.
  Name string

  // Net recorded by `UnixAddr`. Access this field on the net package’s `UnixAddr` value.
  Net string

  // Network returns the address's network name, "unix", "unixgram" or "unixpacket".
  func (v UnixAddr) Network() string

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v UnixAddr) String() string

// ResolveUnixAddr returns an address of Unix domain socket end point.
func ResolveUnixAddr(network, address string) (*UnixAddr, error)

// UnixConn is an implementation of the [Conn] interface for connections to Unix domain sockets.
type UnixConn struct{}

  // SyscallConn returns a raw network connection. This implements the [syscall.Conn] interface.
  func (v UnixConn) SyscallConn() (syscall.RawConn, error)

  // CloseRead shuts down the reading side of the Unix domain connection. Most callers should just use [UnixConn.Close].
  func (v UnixConn) CloseRead() error

  // CloseWrite shuts down the writing side of the Unix domain connection. Most callers should just use [UnixConn.Close].
  func (v UnixConn) CloseWrite() error

  // ReadFromUnix acts like [UnixConn.ReadFrom] but returns a [UnixAddr].
  func (v UnixConn) ReadFromUnix(b []byte) (int, *UnixAddr, error)

  // ReadFrom implements the [PacketConn].ReadFrom method.
  func (v UnixConn) ReadFrom(b []byte) (int, Addr, error)

  // ReadMsgUnix reads a message from c, copying the payload into b and the associated out-of-band data into oob. It returns the number of bytes copied into b, the number of bytes copied into oob, the flags that were set on the message and the source address of the message.
  func (v UnixConn) ReadMsgUnix(b, oob []byte) (n, oobn, flags int, addr *UnixAddr, err error)

  // WriteToUnix acts like [UnixConn.WriteTo] but takes a [UnixAddr].
  func (v UnixConn) WriteToUnix(b []byte, addr *UnixAddr) (int, error)

  // WriteTo implements the [PacketConn].WriteTo method.
  func (v UnixConn) WriteTo(b []byte, addr Addr) (int, error)

  // WriteMsgUnix writes a message to addr via c, copying the payload from b and the associated out-of-band data from oob. It returns the number of payload and out-of-band bytes written.
  func (v UnixConn) WriteMsgUnix(b, oob []byte, addr *UnixAddr) (n, oobn int, err error)

// DialUnix acts like [Dial] for Unix networks.
func DialUnix(network string, laddr, raddr *UnixAddr) (*UnixConn, error)

// UnixListener is a Unix domain socket listener. Clients should typically use variables of type [Listener] instead of assuming Unix domain sockets.
type UnixListener struct{}

  // SyscallConn returns a raw network connection. This implements the [syscall.Conn] interface.
  func (v UnixListener) SyscallConn() (syscall.RawConn, error)

  // AcceptUnix accepts the next incoming call and returns the new connection.
  func (v UnixListener) AcceptUnix() (*UnixConn, error)

  // Accept implements the Accept method in the [Listener] interface. Returned connections will be of type [*UnixConn].
  func (v UnixListener) Accept() (Conn, error)

  // Close stops listening on the Unix address. Already accepted connections are not closed.
  func (v UnixListener) Close() error

  // Addr returns the listener's network address. The [Addr] returned is shared by all invocations of Addr, so do not modify it.
  func (v UnixListener) Addr() Addr

  // SetDeadline sets the deadline associated with the listener. A zero time value disables the deadline.
  func (v UnixListener) SetDeadline(t time.Time) error

  // File returns a copy of the underlying [os.File]. It is the caller's responsibility to close f when finished. Closing l does not affect f, and closing f does not affect l.
  func (v UnixListener) File() (f *os.File, err error)

  // SetUnlinkOnClose sets whether the underlying socket file should be removed from the file system when the listener is closed.
  func (v UnixListener) SetUnlinkOnClose(unlink bool)

// ListenUnix acts like [Listen] for Unix networks.
func ListenUnix(network string, laddr *UnixAddr) (*UnixListener, error)

// ListenUnixgram acts like [ListenPacket] for Unix networks.
func ListenUnixgram(network string, laddr *UnixAddr) (*UnixConn, error)
