#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSHost`. Include `<Foundation/Foundation.h>`.
@interface NSHost : NSObject

  /// Return host from the cache or nil if the named host is not in the cache.
  + (NSHost*)cachedHostWithName: (NSString*)name;

  /// Get current host object.
  + (NSHost*)currentHost;

  /// Clear cache of host info instances.
  + (void)flushHostCache;

  /// Get a host object. Hosts are cached for efficiency. The address must be an IPV4 "dotted decimal" string, e.g. NSHost aHost = [NSHost hostWithAddress:@"192.42.172.1"];
  + (NSHost*)hostWithAddress: (NSString*)address;

  /// Get info for host with given DNS name.
  + (NSHost*)hostWithName: (NSString*)name;

  /// Return host cache management. If enabled, only one object representing each host will be created, and a shared instance will be returned by all methods that return a host.
  + (BOOL)isHostCacheEnabled;

  /// Synonym for +currentHost.
  + (NSHost*)localHost;

  /// Set host cache management. If enabled, only one object representing each host will be created, and a shared instance will be returned by all methods that return a host.
  + (void)setHostCacheEnabled: (BOOL)flag;

  /// Return host address in "dotted decimal" notation, e.g. "192.42.172.1". Chosen arbitrarily if a host has more than one.
  - (NSString*)address;

  /// Return all known addresses for host in "dotted decimal" notation, e.g. "192.42.172.1".
  - (NSArray*)addresses;

  /// Compare hosts. Hosts are equal if they share at least one address
  - (BOOL)isEqualToHost: (NSHost*) aHost;

  /// If the receiver is the currentHost, returns the default name of the computer, otherwise returns nil.
  - (NSString*)localizedName;

  /// Return host name. Chosen arbitrarily if a host has more than one.
  - (NSString*)name;

  /// Return all known names for host.
  - (NSArray*)names;

@end
