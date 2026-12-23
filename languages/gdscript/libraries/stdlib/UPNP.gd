## Universal Plug and Play (UPnP) functions for network device discovery, querying and port forwarding.
class UPNP extends RefCounted:

  ## Adds the given `UPNPDevice` to the list of discovered devices.
  func add_device(device: UPNPDevice) -> void: pass

  ## Adds a mapping to forward the external `port` (between 1 and 65535, although recommended to use port 1024 or above) on the default gateway (see `get_gateway`) to the `port_internal` on the local machine for the given protocol `proto` (either `"TCP"` or `"UDP"`, with UDP being the default). If a port mapping for the given port and protocol combination already exists on that gateway device, this method tries to overwrite it. If that is not desired, you can retrieve the gateway manually with `get_gateway` and call `add_port_mapping` on it, if any. Note that forwarding a well-known port (below 1024) with UPnP may fail depending on the device.
  func add_port_mapping(port: int, port_internal: int = 0, desc: String = "", proto: String = "UDP", duration: int = 0) -> int: pass

  ## Clears the list of discovered devices.
  func clear_devices() -> void: pass

  ## Deletes the port mapping for the given port and protocol combination on the default gateway (see `get_gateway`) if one exists. `port` must be a valid port between 1 and 65535, `proto` can be either `"TCP"` or `"UDP"`. May be refused for mappings pointing to addresses other than this one, for well-known ports (below 1024), or for mappings not added via UPnP. See `UPNPResult` for possible return values.
  func delete_port_mapping(port: int, proto: String = "UDP") -> int: pass

  ## Discovers local `UPNPDevice`s. Clears the list of previously discovered devices.
  func discover(timeout: int = 2000, ttl: int = 2, device_filter: String = "InternetGatewayDevice") -> int: pass

  ## Returns the `UPNPDevice` at the given `index`.
  func get_device(index: int) -> UPNPDevice: pass

  ## Returns the number of discovered `UPNPDevice`s.
  func get_device_count() -> int: pass

  ## Returns the default gateway. That is the first discovered `UPNPDevice` that is also a valid IGD (InternetGatewayDevice).
  func get_gateway() -> UPNPDevice: pass

  ## Returns the external `IP` address of the default gateway (see `get_gateway`) as string. Returns an empty string on error.
  func query_external_address() -> String: pass

  ## Removes the device at `index` from the list of discovered devices.
  func remove_device(index: int) -> void: pass

  ## Sets the device at `index` from the list of discovered devices to `device`.
  func set_device(index: int, device: UPNPDevice) -> void: pass

  ## If `true`, IPv6 is used for `UPNPDevice` discovery.
  var discover_ipv6: bool

  ## If `0`, the local port to use for discovery is chosen automatically by the system. If `1`, discovery will be done from the source port 1900 (same as destination port). Otherwise, the value will be used as the port.
  var discover_local_port: int

  ## Multicast interface to use for discovery. Uses the default multicast interface if empty.
  var discover_multicast_if: String

  ## UPNP command or discovery was successful.
  const UPNP_RESULT_SUCCESS = 0

  ## Not authorized to use the command on the `UPNPDevice`. May be returned when the user disabled UPNP on their router.
  const UPNP_RESULT_NOT_AUTHORIZED = 1

  ## No port mapping was found for the given port, protocol combination on the given `UPNPDevice`.
  const UPNP_RESULT_PORT_MAPPING_NOT_FOUND = 2

  ## Inconsistent parameters.
  const UPNP_RESULT_INCONSISTENT_PARAMETERS = 3

  ## No such entry in array. May be returned if a given port, protocol combination is not found on a `UPNPDevice`.
  const UPNP_RESULT_NO_SUCH_ENTRY_IN_ARRAY = 4

  ## The action failed.
  const UPNP_RESULT_ACTION_FAILED = 5

  ## The `UPNPDevice` does not allow wildcard values for the source IP address.
  const UPNP_RESULT_SRC_IP_WILDCARD_NOT_PERMITTED = 6

  ## The `UPNPDevice` does not allow wildcard values for the external port.
  const UPNP_RESULT_EXT_PORT_WILDCARD_NOT_PERMITTED = 7

  ## The `UPNPDevice` does not allow wildcard values for the internal port.
  const UPNP_RESULT_INT_PORT_WILDCARD_NOT_PERMITTED = 8

  ## The remote host value must be a wildcard.
  const UPNP_RESULT_REMOTE_HOST_MUST_BE_WILDCARD = 9

  ## The external port value must be a wildcard.
  const UPNP_RESULT_EXT_PORT_MUST_BE_WILDCARD = 10

  ## No port maps are available. May also be returned if port mapping functionality is not available.
  const UPNP_RESULT_NO_PORT_MAPS_AVAILABLE = 11

  ## Conflict with other mechanism. May be returned instead of `UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING` if a port mapping conflicts with an existing one.
  const UPNP_RESULT_CONFLICT_WITH_OTHER_MECHANISM = 12

  ## Conflict with an existing port mapping.
  const UPNP_RESULT_CONFLICT_WITH_OTHER_MAPPING = 13

  ## External and internal port values must be the same.
  const UPNP_RESULT_SAME_PORT_VALUES_REQUIRED = 14

  ## Only permanent leases are supported. Do not use the `duration` parameter when adding port mappings.
  const UPNP_RESULT_ONLY_PERMANENT_LEASE_SUPPORTED = 15

  ## Invalid gateway.
  const UPNP_RESULT_INVALID_GATEWAY = 16

  ## Invalid port.
  const UPNP_RESULT_INVALID_PORT = 17

  ## Invalid protocol.
  const UPNP_RESULT_INVALID_PROTOCOL = 18

  ## Invalid duration.
  const UPNP_RESULT_INVALID_DURATION = 19

  ## Invalid arguments.
  const UPNP_RESULT_INVALID_ARGS = 20

  ## Invalid response.
  const UPNP_RESULT_INVALID_RESPONSE = 21

  ## Invalid parameter.
  const UPNP_RESULT_INVALID_PARAM = 22

  ## HTTP error.
  const UPNP_RESULT_HTTP_ERROR = 23

  ## Socket error.
  const UPNP_RESULT_SOCKET_ERROR = 24

  ## Error allocating memory.
  const UPNP_RESULT_MEM_ALLOC_ERROR = 25

  ## No gateway available. You may need to call `discover` first, or discovery didn't detect any valid IGDs (InternetGatewayDevices).
  const UPNP_RESULT_NO_GATEWAY = 26

  ## No devices available. You may need to call `discover` first, or discovery didn't detect any valid `UPNPDevice`s.
  const UPNP_RESULT_NO_DEVICES = 27

  ## Unknown error.
  const UPNP_RESULT_UNKNOWN_ERROR = 28
