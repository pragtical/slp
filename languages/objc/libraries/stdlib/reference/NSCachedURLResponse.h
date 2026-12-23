#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSCachedURLResponse`. Include `<Foundation/Foundation.h>`.
@interface NSCachedURLResponse : NSObject

  /// Returns the data with which the receiver was initialised.
  - (NSData *)data;

  /// Uses the NSURLCacheStorageAllowed policy to cache the specified response and data. Returns the cached response.
  - (id)initWithResponse: (NSURLResponse *)response data: (NSData *)data;

  /// Returns the receiver initialized with the provided parameters.
  - (id)initWithResponse: (NSURLResponse *)response data: (NSData *)data userInfo: (NSDictionary *)userInfo storagePolicy: (NSURLCacheStoragePolicy)storagePolicy;

  /// Returns the response with which the receiver was initialised.
  - (NSURLResponse *)response;

  /// Returns the storage policy with which the receiver was initialised.
  - (NSURLCacheStoragePolicy)storagePolicy;

  /// Returns the user info dictionary with which the receiver was initialised (if any).
  - (NSDictionary *)userInfo;

@end
