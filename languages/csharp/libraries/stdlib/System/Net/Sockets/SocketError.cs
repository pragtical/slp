using System.Net.Sockets;

/// <summary>Defines error codes for the `System.Net.Sockets.Socket` class.</summary>
public enum SocketError {

  /// <summary>An unspecified `System.Net.Sockets.Socket` error has occurred.</summary>
  SocketError,

  /// <summary>The `System.Net.Sockets.Socket` operation succeeded.</summary>
  Success,

  /// <summary>The overlapped operation was aborted due to the closure of the `System.Net.Sockets.Socket`.</summary>
  OperationAborted,

  /// <summary>The application has initiated an overlapped operation that cannot be completed immediately.</summary>
  IOPending,

  /// <summary>A blocking `System.Net.Sockets.Socket` call was canceled.</summary>
  Interrupted,

  /// <summary>An attempt was made to access a `System.Net.Sockets.Socket` in a way that is forbidden by its access permissions.</summary>
  AccessDenied,

  /// <summary>An invalid pointer address was detected by the underlying socket provider.</summary>
  Fault,

  /// <summary>An invalid argument was supplied to a `System.Net.Sockets.Socket` member.</summary>
  InvalidArgument,

  /// <summary>There are too many open sockets in the underlying socket provider.</summary>
  TooManyOpenSockets,

  /// <summary>An operation on a nonblocking socket cannot be completed immediately.</summary>
  WouldBlock,

  /// <summary>A blocking operation is in progress.</summary>
  InProgress,

  /// <summary>The nonblocking `System.Net.Sockets.Socket` already has an operation in progress.</summary>
  AlreadyInProgress,

  /// <summary>A `System.Net.Sockets.Socket` operation was attempted on a non-socket.</summary>
  NotSocket,

  /// <summary>A required address was omitted from an operation on a `System.Net.Sockets.Socket`.</summary>
  DestinationAddressRequired,

  /// <summary>The datagram is too long.</summary>
  MessageSize,

  /// <summary>The protocol type is incorrect for this `System.Net.Sockets.Socket`.</summary>
  ProtocolType,

  /// <summary>An unknown, invalid, or unsupported option or level was used with a `System.Net.Sockets.Socket`.</summary>
  ProtocolOption,

  /// <summary>The protocol is not implemented or has not been configured.</summary>
  ProtocolNotSupported,

  /// <summary>The support for the specified socket type does not exist in this address family.</summary>
  SocketNotSupported,

  /// <summary>The address family is not supported by the protocol family.</summary>
  OperationNotSupported,

  /// <summary>The protocol family is not implemented or has not been configured.</summary>
  ProtocolFamilyNotSupported,

  /// <summary>The address family specified is not supported. This error is returned if the IPv6 address family was specified and the IPv6 stack is not installed on the local machine. This error is returned if the IPv4 address family was specified and the IPv4 stack is not installed on the local machine.</summary>
  AddressFamilyNotSupported,

  /// <summary>Only one use of an address is normally permitted.</summary>
  AddressAlreadyInUse,

  /// <summary>The selected IP address is not valid in this context.</summary>
  AddressNotAvailable,

  /// <summary>The network is not available.</summary>
  NetworkDown,

  /// <summary>No route to the remote host exists.</summary>
  NetworkUnreachable,

  /// <summary>The application tried to set `System.Net.Sockets.SocketOptionName.KeepAlive` on a connection that has already timed out.</summary>
  NetworkReset,

  /// <summary>The connection was aborted by .NET or the underlying socket provider.</summary>
  ConnectionAborted,

  /// <summary>The connection was reset by the remote peer.</summary>
  ConnectionReset,

  /// <summary>No free buffer space is available for a `System.Net.Sockets.Socket` operation.</summary>
  NoBufferSpaceAvailable,

  /// <summary>The `System.Net.Sockets.Socket` is already connected.</summary>
  IsConnected,

  /// <summary>The application tried to send or receive data, and the `System.Net.Sockets.Socket` is not connected.</summary>
  NotConnected,

  /// <summary>A request to send or receive data was disallowed because the `System.Net.Sockets.Socket` has already been closed.</summary>
  Shutdown,

  /// <summary>The connection attempt timed out, or the connected host has failed to respond.</summary>
  TimedOut,

  /// <summary>The remote host is actively refusing a connection.</summary>
  ConnectionRefused,

  /// <summary>The operation failed because the remote host is down.</summary>
  HostDown,

  /// <summary>There is no network route to the specified host.</summary>
  HostUnreachable,

  /// <summary>Too many processes are using the underlying socket provider.</summary>
  ProcessLimit,

  /// <summary>The network subsystem is unavailable.</summary>
  SystemNotReady,

  /// <summary>The version of the underlying socket provider is out of range.</summary>
  VersionNotSupported,

  /// <summary>The underlying socket provider has not been initialized.</summary>
  NotInitialized,

  /// <summary>A graceful shutdown is in progress.</summary>
  Disconnecting,

  /// <summary>The specified class was not found.</summary>
  TypeNotFound,

  /// <summary>No such host is known. The name is not an official host name or alias.</summary>
  HostNotFound,

  /// <summary>The name of the host could not be resolved. Try again later.</summary>
  TryAgain,

  /// <summary>The error is unrecoverable or the requested database cannot be located.</summary>
  NoRecovery,

  /// <summary>The requested name or IP address was not found on the name server.</summary>
  NoData,
}
