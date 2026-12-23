import "core:net"


// Cross-platform Berkeley Sockets, `DNS` resolution and associated procedures.
package net
  // Returns `_accept_tcp(socket, options)`.
  accept_tcp :: proc(socket: TCP_Socket, options := DEFAULT_TCP_OPTIONS) -> (client: TCP_Socket, source: Endpoint, err: Accept_Error)
  // Compare two IP addresses. The sign of the result indicates their order.
  address_compare :: proc(a, b: Address) -> int
  // Address count for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L277)
  address_count :: proc(prefix: Prefix) -> (count: u128, ok: bool)
  // Move by one address within the address family. Check for overflow at the boundary of the address space.
  address_next :: proc(address: Address) -> (next: Address, ok: bool)
  // Move by one address within the address family. Check for overflow at the boundary of the address space.
  address_prev :: proc(address: Address) -> (prev: Address, ok: bool)

  // Returns a temporarily-allocated string representation of the address.
  address_to_string_allocator :: proc(addr: Address, allocator := context.temp_allocator) -> string

  // Returns a string representation of the address using a `strings.Builder`.
  address_to_string_builder :: proc(addr: Address, b: ^strings.Builder) -> string
  // Address unmapped for `net`. Usage: `net.address_unmapped(address)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/addr.odin#L551)
  address_unmapped :: proc(address: Address) -> Address
  // Combine adjacent address blocks into a more compact set of network prefixes.
  aggregate_prefixes :: proc(prefixes: []Prefix, allocator := context.allocator) -> (aggregated: []Prefix, err: runtime.Allocator_Error)
  // Convert any socket to socket.
  any_socket_to_socket :: proc(socket: Any_Socket) -> Socket

  // Parses an IP address in "non-decimal" `inet_aton` form.
  aton :: proc(address_and_maybe_port: string, family: Address_Family, allow_decimal_only := false) -> (addr: Address, ok: bool)
  // Returns `_bind(socket, ep)`.
  bind :: proc(socket: Any_Socket, ep: Endpoint) -> (err: Bind_Error)

  // Returns the endpoint that the given socket is listening / bound on.
  bound_endpoint :: proc(socket: Any_Socket) -> (endpoint: Endpoint, err: Socket_Info_Error)
  // Broadcast address for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L241)
  broadcast_address :: proc(prefix: Prefix) -> (broadcast: IP4_Address, ok: bool)
  // Classify address for `net`. Possible results include `.Multicast`, `.Global_Unicast` and `.Deprecated`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/classify.odin#L21)
  classify_address :: proc(address: Address) -> Address_Category
  // Finish using the resource and release the underlying handle. Check for deferred output errors when closing a writer.
  close :: proc(socket: Any_Socket)
  // Find the longest network prefix containing both inputs.
  common_supernet :: proc(a, b: Prefix) -> (supernet: Prefix, ok: bool)
  // Returns `_create_socket(family, protocol)`.
  create_socket :: proc(family: Address_Family, protocol: Socket_Protocol) -> (socket: Any_Socket, err: Create_Socket_Error)
  // Decode hostname for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/dns.odin#L484)
  decode_hostname :: proc(packet: []u8, start_idx: int, allocator := context.allocator) -> (hostname: string, encode_size: int, ok: bool)

  // `records` slice is also destroyed.
  destroy_dns_records :: proc(records: []DNS_Record, allocator := context.allocator)

  // `destroy_interfaces` cleans up a list of network interfaces retrieved by e.g. `enumerate_interfaces`.
  destroy_interfaces :: proc(interfaces: []Network_Interface, allocator := context.allocator)

  // Dial from an Address.
  dial_tcp_from_address_and_port :: proc(address: Address, port: int, options := DEFAULT_TCP_OPTIONS) -> (socket: TCP_Socket, err: Network_Error)

  // Dial from an Endpoint.
  dial_tcp_from_endpoint :: proc(endpoint: Endpoint, options := DEFAULT_TCP_OPTIONS) -> (socket: TCP_Socket, err: Network_Error)

  // Expects the `host` as Host.
  dial_tcp_from_host :: proc(host: Host, options := DEFAULT_TCP_OPTIONS) -> (socket: TCP_Socket, err: Network_Error)

  // Expects the `target` as a Host_OrEndpoint. Unwraps the underlying type and calls `dial_tcp_from_host` or `dial_tcp_from_endpoint`.
  dial_tcp_from_host_or_endpoint :: proc(target: Host_Or_Endpoint, options := DEFAULT_TCP_OPTIONS) -> (socket: TCP_Socket, err: Network_Error)

  // Expects both hostname and port to be present in the `hostname_and_port` parameter, either as: `a.host.name:9999`, or as `1.2.3.4:9999`, or IP6 equivalent.
  dial_tcp_from_hostname_and_port_string :: proc(hostname_and_port: string, options := DEFAULT_TCP_OPTIONS) -> (socket: TCP_Socket, err: Network_Error)

  // Expects the `hostname` as a string and `port` as a `int`. `parse_hostname_or_endpoint` is called and the `hostname` will be resolved into an IP.
  dial_tcp_from_hostname_with_port_override :: proc(hostname: string, port: int, options := DEFAULT_TCP_OPTIONS) -> (socket: TCP_Socket, err: Network_Error)

  // www.google.com -> 3www6google3com0
  encode_hostname :: proc(b: ^strings.Builder, hostname: string) -> (ok: bool)

  // Returns a temporarily-allocated string representation of the endpoint. If there's a port, uses the `ip4address:port` or `[ip6address]:port` format, respectively.
  endpoint_to_string_allocator :: proc(ep: Endpoint, allocator := context.temp_allocator) -> string

  // Returns a string representation of the endpoint using a `strings.Builder`. If there's a port, uses the `ip4address:port` or `[ip6address]:port` format, respectively.
  endpoint_to_string_builder :: proc(ep: Endpoint, b: ^strings.Builder) -> string

  // `enumerate_interfaces` retrieves a list of network interfaces with their associated properties.
  enumerate_interfaces :: proc(allocator := context.allocator) -> (interfaces: []Network_Interface, err: Interfaces_Error)
  // Family from address for `net`. Possible results include `.IP4` and `.IP6`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/addr.odin#L716)
  family_from_address :: proc(addr: Address) -> Address_Family
  // Returns `family_from_address(ep.address)`.
  family_from_endpoint :: proc(ep: Endpoint) -> Address_Family
  // First host for `net`. When `!ok`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L255)
  first_host :: proc(prefix: Prefix, include_anycast := false) -> Address

  // A generic DNS client usable on any platform. Performs a recursive DNS query for records of a particular type for the hostname.
  get_dns_records_from_nameservers :: proc(hostname: string, type: DNS_Record_Type, name_servers: []Endpoint, host_overrides: []DNS_Record, allocator := context.allocator) -> (records: []DNS_Record, err: DNS_Error)

  // Performs a recursive DNS query for records of a particular type for the hostname using the OS.
  get_dns_records_from_os :: proc(hostname: string, type: DNS_Record_Type, allocator := context.allocator) -> (records: []DNS_Record, err: DNS_Error)

  // Returns an address for each interface that can be bound to.
  get_network_interfaces :: proc() -> []Address
  // Host count for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L285)
  host_count :: proc(prefix: Prefix, include_anycast := false) -> (count: u128, ok: bool)
  // Construct a bit mask from the prefix length. A netmask selects the network bits and a hostmask selects their complement.
  hostmask_from_length :: proc(family: Address_Family, length: int) -> (hostmask: Address, ok: bool)
  // Init DNS configuration for `net`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/dns.odin#L50)
  init_dns_configuration :: proc()
  // Returns `transmute(IP4_Address)u32be(value)`.
  ip4_from_u32 :: proc(value: u32) -> IP4_Address
  // Convert ip4 to u32. Returns `u32(transmute(u32be)address)`.
  ip4_to_u32 :: proc(address: IP4_Address) -> u32
  // Returns `transmute(IP6_Address)u128be(value)`.
  ip6_from_u128 :: proc(value: u128) -> IP6_Address
  // Convert ip6 to u128. Returns `u128(transmute(u128be)address)`.
  ip6_to_u128 :: proc(address: IP6_Address) -> u128
  // Test whether the input is benchmarking under the rules of `net`. Returns `classify_address(address) == .Benchmarking`.
  is_benchmarking :: proc(address: Address) -> bool
  // Test whether the input is directed broadcast under the rules of `net`.
  is_directed_broadcast :: proc(prefix: Prefix, address: Address) -> bool
  // Test whether the input is documentation under the rules of `net`. Returns `classify_address(address) == .Documentation`.
  is_documentation :: proc(address: Address) -> bool
  // Test whether the input is global unicast under the rules of `net`. Returns `classify_address(address) == .Global_Unicast`.
  is_global_unicast :: proc(address: Address) -> bool
  // Test whether the input is globally reachable under the rules of `net`.
  is_globally_reachable :: proc(address: Address) -> bool
  // Test whether the input is ip4 mapped under the rules of `net`.
  is_ip4_mapped :: proc(address: Address) -> bool
  // Test whether the input is limited broadcast under the rules of `net`. Returns `classify_address(address) == .Limited_Broadcast`.
  is_limited_broadcast :: proc(address: Address) -> bool
  // Test whether the input is link local under the rules of `net`. Returns `classify_address(address) == .Link_Local`.
  is_link_local :: proc(address: Address) -> bool
  // Test whether the input is loopback under the rules of `net`. Returns `classify_address(address) == .Loopback`.
  is_loopback :: proc(address: Address) -> bool
  // Test whether the input is multicast under the rules of `net`. Returns `classify_address(address) == .Multicast`.
  is_multicast :: proc(address: Address) -> bool
  // Test whether the input is private use under the rules of `net`. Returns `classify_address(address) == .Private_Use`.
  is_private_use :: proc(address: Address) -> bool
  // Test whether the input is shared address under the rules of `net`. Returns `classify_address(address) == .Shared_Address`.
  is_shared_address :: proc(address: Address) -> bool
  // Test whether the input is unique local under the rules of `net`. Returns `classify_address(address) == .Unique_Local`.
  is_unique_local :: proc(address: Address) -> bool
  // Test whether the input is unspecified under the rules of `net`. Returns `classify_address(address) == .Unspecified`.
  is_unspecified :: proc(address: Address) -> bool

  // Joins an address or hostname with a port, allocated using an Allocator.
  join_port_allocator :: proc(address_or_host: string, port: int, allocator := context.allocator) -> string

  // Joins an address or hostname with a port, allocated using a `strings.Builder`.
  join_port_builder :: proc(address_or_host: string, port: int, b: ^strings.Builder) -> string
  // Combine URL components with the appropriate separators. Use URL escaping for reserved characters in individual components.
  join_url :: proc(scheme, host, path: string, queries: map[string]string, fragment: string, allocator := context.allocator) -> string
  // Last address for `net`. When `!ok`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L233)
  last_address :: proc(prefix: Prefix) -> Address
  // Last host for `net`. When `!ok`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L266)
  last_host :: proc(prefix: Prefix) -> Address

  // Retrieve a platform specific error code, for when the categorized cross-platform errors are not enough.
  last_platform_error :: proc() -> i32

  // Retrieve a stringified version of the last platform error.
  last_platform_error_string :: proc() -> string
  // Length from netmask for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L197)
  length_from_netmask :: proc(netmask: Netmask) -> (length: int, ok: bool)

  // Creates a TCP socket and starts listening on the given endpoint.
  listen_tcp :: proc(interface_endpoint: Endpoint, backlog := 1000) -> (socket: TCP_Socket, err: Network_Error)
  // Load hosts for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/dns_os.odin#L18)
  load_hosts :: proc(hosts_file_path: string, allocator := context.allocator) -> (hosts: []DNS_Host_Entry, ok: bool)
  // Load resolv conf for `net`. Updates `context.allocator`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/dns_os.odin#L7)
  load_resolv_conf :: proc(resolv_conf_path: string, allocator := context.allocator) -> (name_servers: []Endpoint, ok: bool)

  // This type of socket is bound immediately, which enables it to receive data on the port. Since it's UDP, it's also able to send data without receiving any first.
  make_bound_udp_socket :: proc(bound_address: Address, port: int) -> (socket: UDP_Socket, err: Network_Error)
  // Make DNS packet for `net`. When `!ok`, returns `nil, .Invalid_Hostname_Error`. Requires `len(buf) >= DNS_PACKET_MIN_LEN`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/dns.odin#L254)
  make_dns_packet :: proc(buf: []byte, id: u16be, hostname: string, type: DNS_Record_Type) -> (packet: []byte, err: DNS_Error)

  // This type of socket becomes bound when you try to send data. It is likely what you want if you want to send data unsolicited.
  make_unbound_udp_socket :: proc(family: Address_Family) -> (socket: UDP_Socket, err: Create_Socket_Error)
  // Convert map prefix to ip6. Check the success flag before using the converted value.
  map_prefix_to_ip6 :: proc(prefix: IP4_Prefix) -> (mapped: IP6_Prefix, ok: bool)
  // Convert an IPv4 address to its IPv4-mapped IPv6 form with the `::ffff:` prefix. An IPv6 input passes through unchanged.
  map_to_ip6 :: proc(addr: Address) -> Address
  // Multicast scope for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/classify.odin#L60)
  multicast_scope :: proc(address: Address) -> (scope: Multicast_Scope, ok: bool)
  // Construct a bit mask from the prefix length. A netmask selects the network bits and a hostmask selects their complement.
  netmask_from_length :: proc(family: Address_Family, length: int) -> (netmask: Netmask, ok: bool)
  // Clear the bits outside the prefix to obtain the canonical network address.
  network_address :: proc(prefix: Prefix) -> Address
  // Pack DNS header for `net`. Usage: `net.pack_dns_header(hdr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/dns.odin#L306)
  pack_dns_header :: proc(hdr: DNS_Header) -> (id: u16be, bits: u16be)

  // Try parsing as an IPv6 address. If it's determined not to be, try as an IPv4 address, optionally in non-decimal format.
  parse_address :: proc(address_and_maybe_port: string, non_decimal_address := false) -> Address
  // Consume endpoint from the `net` input. Check `ok` before reading the other returned values.
  parse_endpoint :: proc(endpoint_str: string) -> (ep: Endpoint, ok: bool)

  // Takes a string consisting of a hostname or IP address, and an optional port, and return the component parts in a useful form.
  parse_hostname_or_endpoint :: proc(endpoint_str: string) -> (target: Host_Or_Endpoint, err: Parse_Endpoint_Error)
  // Consume hosts from the `net` input. Check `ok` before reading the other returned values.
  parse_hosts :: proc(stream: io.Stream, allocator := context.allocator) -> (hosts: []DNS_Host_Entry, ok: bool)

  // Expects an IPv4 address with no leading or trailing whitespace: - `a.b.c.d` - `a.b.c.d:port` - `[a.b.c.d]:port`
  parse_ip4_address :: proc(address_and_maybe_port: string, allow_non_decimal := false) -> (addr: IP4_Address, ok: bool)
  // Consume ip4 prefix from the `net` input. Check `ok` before reading the other returned values.
  parse_ip4_prefix :: proc(prefix_string: string, strict := false) -> (prefix: IP4_Prefix, ok: bool)
  // Consume ip6 address from the `net` input. Check `ok` before reading the other returned values.
  parse_ip6_address :: proc(address_and_maybe_port: string) -> (addr: IP6_Address, ok: bool)
  // Consume ip6 prefix from the `net` input. Check `ok` before reading the other returned values.
  parse_ip6_prefix :: proc(prefix_string: string, strict := false) -> (prefix: IP6_Prefix, ok: bool)

  // Parses a single unsigned number in requested `bases` from `input`. `max_value` represents the maximum allowed value for this number.
  parse_ip_component :: proc(input: string, max_value := u64(max(u32)), bases := DEFAULT_DIGIT_BASES) -> (value: u64, bytes_consumed: int, ok: bool)
  // Consume prefix from the `net` input. Check `ok` before reading the other returned values.
  parse_prefix :: proc(prefix_string: string, strict := false) -> (prefix: Prefix, ok: bool)
  // Consume range from the `net` input. Check `ok` before reading the other returned values.
  parse_range :: proc(range_string: string) -> (range: Address_Range, ok: bool)
  // Consume record from the `net` input. Check `ok` before reading the other returned values.
  parse_record :: proc(packet: []u8, cur_off: ^int, filter: DNS_Record_Type = nil, allocator := context.allocator) -> (record: DNS_Record, ok: bool)
  // Consume resolv conf from the `net` input. The allocator determines the lifetime of the returned storage.
  parse_resolv_conf :: proc(resolv_str: string, allocator := context.allocator) -> (name_servers: []Endpoint)
  // Consume response from the `net` input. Check `ok` before reading the other returned values.
  parse_response :: proc(response: []u8, filter: DNS_Record_Type = nil, allocator := context.allocator) -> (records: []DNS_Record, xid: u16be, ok: bool)

  // Interpret SOCKET_ADDRESS as an Address
  parse_socket_address :: proc(addr_in: sys.SOCKET_ADDRESS) -> (addr: Endpoint)

  // Returns the endpoint that the given socket is connected to. (Peer's endpoint)
  peer_endpoint :: proc(socket: Any_Socket) -> (endpoint: Endpoint, err: Socket_Info_Error)

  // Decodes `%XX` escapes and `%%` in `encoded_string` into a string allocated with `allocator`. `ok` is false for a malformed escape or if allocation fails.
  percent_decode :: proc(encoded_string: string, allocator := context.allocator) -> (decoded_string: string, ok: bool)
  // Escape bytes that cannot appear literally in the selected URL component using hexadecimal percent sequences.
  percent_encode :: proc(s: string, allocator := context.allocator) -> string

  // Turns a slice of bytes (from e.g. `get_adapters_addresses`) into a "XX:XX:XX:..." string.
  physical_address_to_string :: proc(phy_addr: []u8, allocator := context.allocator) -> (phy_string: string)
  // Test whether this network prefix contains the supplied address or entire subprefix.
  prefix_contains :: proc(prefix: Prefix, address: Address) -> bool
  // Test whether this network prefix contains the supplied address or entire subprefix.
  prefix_contains_prefix :: proc(outer, inner: Prefix) -> bool
  // Prefix exclude for `net`. When `!ok`, returns `nil, .Invalid_Argument`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L407)
  prefix_exclude :: proc(prefix, hole: Prefix, allocator := context.allocator) -> (remainder: []Prefix, err: runtime.Allocator_Error)
  // Prefix from address for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L163)
  prefix_from_address :: proc(address: Address, length: int) -> (prefix: Prefix, ok: bool)
  // Prefix from lease for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L171)
  prefix_from_lease :: proc(lease: Lease) -> (prefix: Prefix, ok: bool)
  // Prefix hostmask for `net`. When `!ok`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L217)
  prefix_hostmask :: proc(prefix: Prefix) -> Address
  // Check that the host bits beyond the network prefix are all zero.
  prefix_is_canonical :: proc(prefix: Prefix) -> bool
  // Clear the bits outside the prefix to obtain the canonical network address.
  prefix_masked :: proc(prefix: Prefix) -> Prefix
  // Prefix netmask for `net`. When `!ok`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L209)
  prefix_netmask :: proc(prefix: Prefix) -> Netmask
  // Prefix next for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L473)
  prefix_next :: proc(prefix: Prefix) -> (next: Prefix, ok: bool)
  // Prefix prev for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L481)
  prefix_prev :: proc(prefix: Prefix) -> (prev: Prefix, ok: bool)
  // Prefix supernet for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L439)
  prefix_supernet :: proc(prefix: Prefix, length: int) -> (supernet: Prefix, ok: bool)
  // Convert prefix to range.
  prefix_to_range :: proc(prefix: Prefix) -> Address_Range
  // Convert prefix to string allocator.
  prefix_to_string_allocator :: proc(prefix: Prefix, allocator := context.temp_allocator) -> string
  // Convert prefix to string builder.
  prefix_to_string_builder :: proc(prefix: Prefix, b: ^strings.Builder) -> string
  // Test whether the two address intervals share at least one address.
  prefixes_overlap :: proc(a, b: Prefix) -> bool
  // Convert prefixes to ranges. The allocator determines the lifetime of the returned storage.
  prefixes_to_ranges :: proc(prefixes: []Prefix, allocator := context.allocator) -> (ranges: []Address_Range, err: runtime.Allocator_Error)
  // Range contains for `net`. Usage: `net.range_contains(range, address)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L337)
  range_contains :: proc(range: Address_Range, address: Address) -> bool
  // Range make for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L320)
  range_make :: proc(first, last: Address) -> (range: Address_Range, ok: bool)
  // Convert range to prefixes. The allocator determines the lifetime of the returned storage.
  range_to_prefixes :: proc(range: Address_Range, allocator := context.allocator) -> (prefixes: []Prefix, err: runtime.Allocator_Error)
  // Convert range to string allocator.
  range_to_string_allocator :: proc(range: Address_Range, allocator := context.temp_allocator) -> string
  // Convert range to string builder.
  range_to_string_builder :: proc(range: Address_Range, b: ^strings.Builder) -> string
  // Test whether the two address intervals share at least one address.
  ranges_overlap :: proc(a, b: Address_Range) -> bool

  // Receive data into a buffer from any socket.
  recv_any :: proc(socket: Any_Socket, buf: []byte) -> (

  // Receive data into a buffer from a TCP socket.
  recv_tcp :: proc(socket: TCP_Socket, buf: []byte) -> (bytes_read: int, err: TCP_Recv_Error)

  // Receive data into a buffer from a UDP socket.
  recv_udp :: proc(socket: UDP_Socket, buf: []byte) -> (bytes_read: int, remote_endpoint: Endpoint, err: UDP_Recv_Error)

  // Resolves a hostname to exactly one IP4 and IP6 endpoint. It's then up to you which one you use. Note that which address you use to open a socket, determines the type of the socket you get.
  resolve :: proc(hostname_and_maybe_port: string) -> (ep4, ep6: Endpoint, err: Network_Error)
  // Resolve the host name to addresses in the selected IP family. Handle lookup failures before using the result.
  resolve_ip4 :: proc(hostname_and_maybe_port: string) -> (ep4: Endpoint, err: Network_Error)
  // Resolve the host name to addresses in the selected IP family. Handle lookup failures before using the result.
  resolve_ip6 :: proc(hostname_and_maybe_port: string) -> (ep6: Endpoint, err: Network_Error)

  // Sends data over the socket.
  send_any :: proc(socket: Any_Socket, buf: []byte, to: Maybe(Endpoint) = nil) -> (

  // Repeatedly sends data until the entire buffer is sent. If a send fails before all data is sent, returns the amount sent up to that point.
  send_tcp :: proc(socket: TCP_Socket, buf: []byte) -> (bytes_written: int, err: TCP_Send_Error)

  // Sends a single UDP datagram packet.
  send_udp :: proc(socket: UDP_Socket, buf: []byte, to: Endpoint) -> (bytes_written: int, err: UDP_Send_Error)
  // Set blocking for `net`. Returns `_set_blocking(socket, should_block)`.
  set_blocking :: proc(socket: Any_Socket, should_block: bool) -> (err: Set_Blocking_Error)
  // Retrieve a stringified version of the last platform error.
  set_last_platform_error :: proc(err: i32)
  // Set option for `net`. Returns `_set_option(socket, option, value, loc)`.
  set_option :: proc(socket: Any_Socket, option: Socket_Option, value: any, loc := #caller_location) -> Socket_Option_Error
  // Returns `_shutdown(socket, manner)`.
  shutdown :: proc(socket: Any_Socket, manner: Shutdown_Manner) -> (err: Shutdown_Error)
  // Skip hostname for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/dns.odin#L439)
  skip_hostname :: proc(packet: []u8, start_idx: int) -> (encode_size: int, ok: bool)
  // Special purpose entry for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/classify.odin#L3)
  special_purpose_entry :: proc(address: Address) -> (entry: Special_Purpose_Entry, ok: bool)

  // Takes an endpoint string and returns its parts. Returns ok=false if port is not a number.
  split_port :: proc(endpoint_str: string) -> (addr_or_host: string, port: int, ok: bool)
  // Divide the network into smaller subnets by extending the network prefix.
  split_prefix :: proc(prefix: Prefix, length: int, allocator := context.allocator) -> (subnets: []Prefix, err: runtime.Allocator_Error)

  // Splits `url` into its scheme, host, path, queries and fragment without copying any of them. Only `queries` is allocated, using `allocator`. It is empty if there are none or if allocation fails.
  split_url :: proc(url: string, allocator := context.allocator) -> (scheme, host, path: string, queries: map[string]string, fragment: string)
  // Count the subnets that fit inside the current network at the requested prefix length.
  subnet_count :: proc(prefix: Prefix, length: int) -> (count: u128, ok: bool)
  // Subnet nth for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/prefix.odin#L459)
  subnet_nth :: proc(prefix: Prefix, length: int, n: u128) -> (subnet: Prefix, ok: bool)
  // Combine adjacent address blocks into a more compact set of network prefixes.
  summarize_prefixes :: proc(prefixes: []Prefix) -> (summary: Prefix, ok: bool)
  // Unmap ip4 for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/addr.odin#L544)
  unmap_ip4 :: proc(address: IP6_Address) -> (unmapped: IP4_Address, ok: bool)
  // Unmap prefix for `net`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/addr.odin#L568)
  unmap_prefix :: proc(prefix: IP6_Prefix) -> (unmapped: IP4_Prefix, ok: bool)
  // Unpack DNS header for `net`. Updates `hdr.id`, `hdr.is_authoritative` and `hdr.is_recursion_available`. [Source](https://github.com/odin-lang/Odin/blob/master/core/net/dns.odin#L328)
  unpack_dns_header :: proc(id: u16be, bits: u16be) -> (hdr: DNS_Header)

  // Uses RFC 952 & RFC 1123
  validate_hostname :: proc(hostname: string) -> (ok: bool)
