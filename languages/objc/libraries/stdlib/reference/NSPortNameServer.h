#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSPortNameServer`. Include `<Foundation/Foundation.h>`.
@interface NSPortNameServer : NSObject

  /// Returns the default port name server for the process. This is a nameserver for host-local connections private to the current user. If you with to create public connections or connections to other hosts, you must use [NSSocketPortNameServer+sharedInstance] instead. This default behavior may be altered by setting the NSPortIsMessagePort user default to NO, in which case an [NSSocketPortNameServer] will be used as the default system name server and you will have to use [NSMessagePortNameServer+sharedInstance] for host-local, private connections.
  + (id)systemDefaultPortNameServer;

  /// Looks up the port with the specified name on the local host and returns it or nil if no port is found with that name. Different nameservers have different namespaces appropriate to the type of port they deal with, so failing to find a named port with one nameserver does not guarantee that a port does with that name does not exist. This is a convenience method calling -portForName:onHost: with a nil host argument.
  - (NSPort*)portForName: (NSString*)name;

  /// Looks up the port with the specified name on host and returns it or nil if no port is found with that name. Different nameservers have different namespaces appropriate to the type of port they deal with, so failing to find a named port with one nameserver does not guarantee that a port does with that name does not exist.
  - (NSPort*)portForName: (NSString*)name onHost: (NSString*)host;

  /// Registers port with the supplied name, so that other processes can look it up to contact it. A port may be registered with more than one name by making multiple calls to this method. Returns YES on success, NO otherwise. The common cause for failure is that another port is already registered with the name. Raises NSInvalidArgumentException if given bad arguments.
  - (BOOL)registerPort: (NSPort*)port forName: (NSString*)name;

  /// Removes any port registration for the supplied name (whether registered in the current process or another). The common cause for failure is that no port is registered with the name. Raises NSInvalidArgumentException if given bad arguments.
  - (BOOL)removePortForName: (NSString*)name;

@end
