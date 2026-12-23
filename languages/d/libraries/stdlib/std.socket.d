import std.socket;
/// Needs to be public so that SocketOSException can be thrown outside of std.socket (since it uses it as a default argument), but it probably doesn't need to actually show up in the docs, since there's not really any public need for it outside of being a default argument.
string formatSocketError(int err);

/// Returns: `true` if the last socket operation failed because the socket was in non-blocking mode and the operation would have blocked, or if the socket is in blocking mode and set a `SNDTIMEO` or `RCVTIMEO`, and the operation timed out.
bool wouldHaveBlocked();

/// Provides _protocol-independent translation from host names to socket addresses. If advanced functionality is not required, consider using `getAddress` for compatibility with older systems.
AddressInfo[] getAddressInfo(T...)(scope const(char)[] node, scope T options);

/// Provides _protocol-independent translation from host names to socket addresses. Uses `getAddressInfo` if the current system supports it, and `InternetHost` otherwise.
Address[] getAddress(scope const(char)[] hostname, scope const(char)[] service = null);

/// Provides _protocol-independent translation from host names to socket addresses. Uses `getAddressInfo` if the current system supports it, and `InternetHost` otherwise.
Address[] getAddress(scope const(char)[] hostname, ushort port);

/// Provides _protocol-independent parsing of network addresses. Does not attempt name resolution. Uses `getAddressInfo` with `AddressInfoFlags.NUMERICHOST` if the current system supports it, and `InternetAddress` otherwise.
Address parseAddress(scope const(char)[] hostaddr, scope const(char)[] service = null);

/// Provides _protocol-independent parsing of network addresses. Does not attempt name resolution. Uses `getAddressInfo` with `AddressInfoFlags.NUMERICHOST` if the current system supports it, and `InternetAddress` otherwise.
Address parseAddress(scope const(char)[] hostaddr, ushort port);

/// Creates a pair of connected sockets.
Socket[2] socketPair();
