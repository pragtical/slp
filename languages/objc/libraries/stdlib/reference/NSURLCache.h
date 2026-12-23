#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLCache`. Include `<Foundation/Foundation.h>`.
@interface NSURLCache : NSObject

  /// Sets the shared [NSURLCache] used throughout the process. If you are going to call this method to specify an alternative to the default cache, you should do so before the shared cache is used in order to avoid loss of data that was in the old cache.
  + (void)setSharedURLCache: (NSURLCache *)cache;

  /// Returns the shared cache instance set by +setSharedURLCache: or, if none has been set, returns an instance initialised with Memory capacity 4 megabytes Disk capacity 20 megabytes Disk path user-library-path/Caches/current-app-name
  + (NSURLCache *)sharedURLCache;

  /// Returns the [NSCachedURLResponse] cached for the specified request or nil if there is no matching response in tthe cache.
  - (NSCachedURLResponse *)cachedResponseForRequest: (NSURLRequest *)request;

  /// Returns the current size (butes) of the data stored in the on-disk cache.
  - (NSUInteger)currentDiskUsage;

  /// Returns the current size (butes) of the data stored in the in-memory cache.
  - (NSUInteger)currentMemoryUsage;

  /// Returns the disk capacity (in bytes) of the cache.
  - (NSUInteger)diskCapacity;

  /// Returns the receiver initialised with the specified capacities (in bytes) and using the specified location on disk for persistent storage.
  - (id)initWithMemoryCapacity: (NSUInteger)memoryCapacity diskCapacity: (NSUInteger)diskCapacity diskPath: (NSString *)path;

  /// Returns the memory capacity (in bytes) of the cache.
  - (NSUInteger)memoryCapacity;

  /// Empties the cache.
  - (void)removeAllCachedResponses;

  /// Removes from the cache (if present) the [NSCachedURLResponse] which was stored using the specified request.
  - (void)removeCachedResponseForRequest: (NSURLRequest *)request;

  /// Sets the disk capacity (in bytes) truncating cache contents if necessary.
  - (void)setDiskCapacity: (NSUInteger)diskCapacity;

  /// Sets the memory capacity (in bytes) truncating cache contents if necessary.
  - (void)setMemoryCapacity: (NSUInteger)memoryCapacity;

  /// Stores cachedResponse in the cache, keyed on request. Replaces any existing response with the same key.
  - (void)storeCachedResponse: (NSCachedURLResponse *)cachedResponse forRequest: (NSURLRequest *)request;

@end
