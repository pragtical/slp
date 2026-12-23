#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSSocketPort`. Include `<Foundation/Foundation.h>`.
@interface NSSocketPort : NSPort

  /// Look up and return an existing NSSocketPort given a host and number, or return nil if one has not been created.
  + (NSSocketPort*)existingPortWithNumber: (uint16_t)number onHost: (NSHost*)aHost;

  /// This is the preferred initialisation method for NSSocketPort . number should be a TCP/IP port number or may be zero for a port on the local host. aHost should be the host for the port or may be nil for the local host. addr is the IP address that MUST be used for this port - if it is nil then, for the local host, the port uses ALL IP addresses, and for a remote host, the port will use the first address that works. shouldListen specifies whether to listen on the port initially.
  + (NSSocketPort*)portWithNumber: (uint16_t)number onHost: (NSHost*)aHost forceAddress: (NSString*)addr listener: (BOOL)shouldListen;

  /// Sets the default options for use of TLS by socket ports. Setting nil (the default) means that TLS is not used. Setting an empty dictionary means that TLS is used with normal options.
  + (void)setClientOptionsForTLS: (NSDictionary*)opts;

  /// Sets the default options for use of TLS by socket ports. Setting nil (the default) means that TLS is not used. Setting an empty dictionary means that TLS is used with normal options.
  + (void)setServerOptionsForTLS: (NSDictionary*)opts;

  /// Returns IP address of underlying socket.
  - (NSString*)address;

  /// This is a callback method used by the NSRunLoop class to determine which descriptors to watch for the port.
  - (void)getFds: (NSInteger*)fds count: (NSInteger*)count;

  /// Delegates processing of a message.
  - (void)handlePortMessage: (NSPortMessage*)m;

  /// Returns host that the underlying socket is connected to.
  - (NSHost*)host;

  /// Returns port number of underlying socket.
  - (uint16_t)portNumber;

  /// Overrides the default options for use of TLS by the receiver. Setting nil (the default) means that TLS is not used. Setting an empty dictionary means that TLS is used with normal options. This method has no effect on network sessions which are already established.
  - (void)setClientOptionsForTLS: (NSDictionary*)opts;

  /// Overrides the default options for use of TLS by the receiver. Setting nil (the default) means that TLS is not used. Setting an empty dictionary means that TLS is used with normal options. This method has no effect on network sessions which are already established.
  - (void)setServerOptionsForTLS: (NSDictionary*)opts;

@end
