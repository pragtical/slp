#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMessagePortNameServer`. Include `<Foundation/Foundation.h>`.
@interface NSMessagePortNameServer : NSPortNameServer

  /// Obtain single instance for this host.
  + (id)sharedInstance;

  /// Returns the [NSMessagePort] instance registered for the specified name if it exists on the local host.
  - (NSPort*)portForName: (NSString*)name;

  /// Returns the port registered for the specified name (if it exists). The host must be an empty string or nil, since [NSMessagePort] instances on other hosts are inaccessible from the current host.
  - (NSPort*)portForName: (NSString*)name onHost: (NSString*)host;

@end
