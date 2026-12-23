#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLSessionConfiguration`. Include `<Foundation/Foundation.h>`.
@interface NSURLSessionConfiguration : NSObject

  /// Permits a session to be configured so that older connections are reused. A value of zero or less uses the default behavior where connections are reused as long as they are not older than 118 seconds, which is reasonable for the vast majority if situations.
  - (NSInteger)HTTPMaximumConnectionLifetime;

  /// Indicates whether the session should set cookies. This property controls whether tasks within sessions based on this configuration should automatically include cookies from the shared cookie store when making requests. If set to NO, you must manually provide cookies by adding a Cookie header through the session's HTTPAdditionalHeaders property or on a per-request basis using a custom NSURLRequest object. The default value is YES. See Also: - HTTPCookieAcceptPolicy - HTTPCookieStorage - NSHTTPCookieStorage - NSHTTPCookie
  - (BOOL)HTTPShouldSetCookies;

  /// HTTP/1.1 pipelining is not implemented. This flag is ignored.
  - (BOOL)HTTPShouldUsePipelining;

  /// Sets whether the session should set cookies. This method controls whether tasks within sessions based on this configuration should automatically include cookies from the shared cookie store when making requests. If set to NO, you must manually provide cookies by adding a Cookie header through the session's HTTPAdditionalHeaders property or on a per-request basis using a custom NSURLRequest object. The default value is YES. See Also: - HTTPCookieAcceptPolicy - HTTPCookieStorage - NSHTTPCookieStorage - NSHTTPCookie
  - (void)setHTTPShouldSetCookies: (BOOL)flag;

  /// Sets the timeout interval to use when waiting for additional data to arrive.
  - (void)setTimeoutIntervalForRequest: (NSTimeInterval)interval;

  /// Sets the maximum amount of time that a resource request should be allowed to take.
  - (void)setTimeoutIntervalForResource: (NSTimeInterval)interval;

  /// Gets the timeout interval to use when waiting for additional data to arrive. The request timeout interval controls how long (in seconds) a task should wait for additional data to arrive before giving up. The timer is reset whenever new data arrives. When the request timer reaches the specified interval without receiving any new data, it triggers a timeout. Currently not used by NSURLSession.
  - (NSTimeInterval)timeoutIntervalForRequest;

  /// Gets the maximum amount of time that a resource request should be allowed to take. The resource timeout interval controls how long (in seconds) to wait for an entire resource to transfer before giving up. The resource timer starts when the request is initiated and counts until either the request completes or this timeout interval is reached, whichever comes first.
  - (NSTimeInterval)timeoutIntervalForResource;

@end
