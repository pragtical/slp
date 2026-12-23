## Universal Plug and Play (UPnP) device.
class UPNPDevice extends RefCounted:

  ## Adds a port mapping to forward the given external port on this `UPNPDevice` for the given protocol to the local machine. See `UPNP.add_port_mapping`.
  func add_port_mapping(port: int, port_internal: int = 0, desc: String = "", proto: String = "UDP", duration: int = 0) -> int: pass

  ## Deletes the port mapping identified by the given port and protocol combination on this device. See `UPNP.delete_port_mapping`.
  func delete_port_mapping(port: int, proto: String = "UDP") -> int: pass

  ## Returns `true` if this is a valid IGD (InternetGatewayDevice) which potentially supports port forwarding.
  func is_valid_gateway() -> bool: pass

  ## Returns the external IP address of this `UPNPDevice` or an empty string.
  func query_external_address() -> String: pass

  ## URL to the device description.
  var description_url: String

  ## IDG control URL.
  var igd_control_url: String

  ## Address of the local machine in the network connecting it to this `UPNPDevice`.
  var igd_our_addr: String

  ## IGD service type.
  var igd_service_type: String

  ## IGD status.
  var igd_status: int

  ## Service type.
  var service_type: String

  ## OK.
  const IGD_STATUS_OK = 0

  ## HTTP error.
  const IGD_STATUS_HTTP_ERROR = 1

  ## Empty HTTP response.
  const IGD_STATUS_HTTP_EMPTY = 2

  ## Returned response contained no URLs.
  const IGD_STATUS_NO_URLS = 3

  ## Not a valid IGD.
  const IGD_STATUS_NO_IGD = 4

  ## Disconnected.
  const IGD_STATUS_DISCONNECTED = 5

  ## Unknown device.
  const IGD_STATUS_UNKNOWN_DEVICE = 6

  ## Invalid control.
  const IGD_STATUS_INVALID_CONTROL = 7

  ## Memory allocation error.
  const IGD_STATUS_MALLOC_ERROR = 8

  ## Unknown error.
  const IGD_STATUS_UNKNOWN_ERROR = 9
