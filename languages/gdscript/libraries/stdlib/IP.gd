## Internet protocol (IP) support functions such as DNS resolution.
class IP extends Object:

  ## Removes all of a `hostname`'s cached references. If no `hostname` is given, all cached IP addresses are removed.
  func clear_cache(hostname: String = "") -> void: pass

  ## Removes a given item `id` from the queue. This should be used to free a queue after it has completed to enable more queries to happen.
  func erase_resolve_item(id: int) -> void: pass

  ## Returns all the user's current IPv4 and IPv6 addresses as an array.
  func get_local_addresses() -> PackedStringArray: pass

  ## Returns all network adapters as an array.
  func get_local_interfaces() -> Dictionary[]: pass

  ## Returns a queued hostname's IP address, given its queue `id`. Returns an empty string on error or if resolution hasn't happened yet (see `get_resolve_item_status`).
  func get_resolve_item_address(id: int) -> String: pass

  ## Returns resolved addresses, or an empty array if an error happened or resolution didn't happen yet (see `get_resolve_item_status`).
  func get_resolve_item_addresses(id: int) -> Array: pass

  ## Returns a queued hostname's status as a `ResolverStatus` constant, given its queue `id`.
  func get_resolve_item_status(id: int) -> int: pass

  ## Returns a given hostname's IPv4 or IPv6 address when resolved (blocking-type method). The address type returned depends on the `Type` constant given as `ip_type`.
  func resolve_hostname(host: String, ip_type: int = 3) -> String: pass

  ## Resolves a given hostname in a blocking way. Addresses are returned as an `Array` of IPv4 or IPv6 addresses depending on `ip_type`.
  func resolve_hostname_addresses(host: String, ip_type: int = 3) -> PackedStringArray: pass

  ## Creates a queue item to resolve a hostname to an IPv4 or IPv6 address depending on the `Type` constant given as `ip_type`. Returns the queue ID if successful, or `RESOLVER_INVALID_ID` on error.
  func resolve_hostname_queue_item(host: String, ip_type: int = 3) -> int: pass

  ## DNS hostname resolver status: No status.
  const RESOLVER_STATUS_NONE = 0

  ## DNS hostname resolver status: Waiting.
  const RESOLVER_STATUS_WAITING = 1

  ## DNS hostname resolver status: Done.
  const RESOLVER_STATUS_DONE = 2

  ## DNS hostname resolver status: Error.
  const RESOLVER_STATUS_ERROR = 3

  ## Maximum number of concurrent DNS resolver queries allowed, `RESOLVER_INVALID_ID` is returned if exceeded.
  const RESOLVER_MAX_QUERIES = 256

  ## Invalid ID constant. Returned if `RESOLVER_MAX_QUERIES` is exceeded.
  const RESOLVER_INVALID_ID = -1

  ## Address type: None.
  const TYPE_NONE = 0

  ## Address type: Internet protocol version 4 (IPv4).
  const TYPE_IPV4 = 1

  ## Address type: Internet protocol version 6 (IPv6).
  const TYPE_IPV6 = 2

  ## Address type: Any.
  const TYPE_ANY = 3
