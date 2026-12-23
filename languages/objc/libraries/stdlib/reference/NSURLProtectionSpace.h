#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLProtectionSpace`. Include `<Foundation/Foundation.h>`.
@interface NSURLProtectionSpace : NSObject

  /// Returns the authentication method used for this protection space.
  - (NSString *)authenticationMethod;

  /// Returns the host (or proxy host) set in the receiver.
  - (NSString *)host;

  /// Initialises the receiver with host, port, and protocol identifying the protection space. For some protocols the realm identifies a space within the host, for others it may be nil.
  - (id)initWithHost: (NSString *)host port: (NSInteger)port protocol: (NSString *)protocol realm: (NSString *)realm authenticationMethod: (NSString *)authenticationMethod;

  /// This is like -initWithHost:port:protocol:realm:authenticationMethod: except that it uses a proxy host and proxy type rather than an actual host and a protocol.
  - (id)initWithProxyHost: (NSString *)host port: (NSInteger)port type: (NSString *)type realm: (NSString *)realm authenticationMethod: (NSString *)authenticationMethod;

  /// Returns a flag to indicate whether this protection space is on a proxy server or not.
  - (BOOL)isProxy;

  /// Returns the port set for this receiver or zero if none was set.
  - (NSInteger)port;

  /// Returns the protocol of the receiver or nil if it is a proxy.
  - (NSString *)protocol;

  /// Returns the proxy type set for the receiver or nil if it's not a proxy.
  - (NSString *)proxyType;

  /// Returns the realm (or nil) which was set in the receiver upon initialisation.
  - (NSString *)realm;

  /// Returns a flag to indicate whether the password for this protection space will be sent over a secure mechanism.
  - (BOOL)receivesCredentialSecurely;

@end
