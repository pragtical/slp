#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSSocketPortNameServer`. Include `<Foundation/Foundation.h>`.
@interface NSSocketPortNameServer : NSPortNameServer

  /// Returns the shared name server object for [NSSocketPort] objects.
  + (id)sharedInstance;

  /// Concrete implementation of [NSPortNameServer-portForName:onHost:] Looks up and returns a port with the specified name and host. If host is nil or an empty string, this performs a lookup for a port on the current host. If host is an asterisk ('*') then the lookup returns the first port found with the specified name on any machine on the local network. Returns nil if no matching port could be found.
  - (NSPort*)portForName: (NSString*)name onHost: (NSString*)host;

  /// Concrete implementation of [NSPortNameServer-registerPort:forName:] Registers the port with the specified name such that it is available on all the IP addresses of the host on which the process is running. Returns YES on success, NO on failure (eg the name is already in use or there is a problem registering for some reason).
  - (BOOL)registerPort: (NSPort*)port forName: (NSString*)name;

  /// Concrete implementation of [NSPortNameServer-removePortForName:] Unregisters the specified name from any associated port on the local host. Returns YES on success, NO on failure.
  - (BOOL)removePortForName: (NSString*)name;

@end
