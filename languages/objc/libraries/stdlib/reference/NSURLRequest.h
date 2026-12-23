#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLRequest`. Include `<Foundation/Foundation.h>`.
@interface NSURLRequest : NSObject

  /// Returns an autoreleased instance initialised with the specified URL and with the default cache policy (NSURLRequestUseProtocolCachePolicy) and a sixty second timeout.
  + (instancetype)requestWithURL: (NSURL *)URL;

  /// Returns an autoreleased instance initialised with the specified URL, cachePolicy, and timeoutInterval.
  + (instancetype)requestWithURL: (NSURL *)URL cachePolicy: (NSURLRequestCachePolicy)cachePolicy timeoutInterval: (NSTimeInterval)timeoutInterval;

  /// Returns the body of the reques ... this is the data sent in a POST request.
  - (NSData *)HTTPBody;

  /// Returns the currently set stream (if any) to be used to provide data to send as the request body. Of course, any attempt to modify this stream may mess up the load operation in progress.
  - (NSInputStream *)HTTPBodyStream;

  /// Returns the HTTP method assiciated with the receiver.
  - (NSString *)HTTPMethod;

  /// Returns a flag indicating whether this request should use standard cookie handling (sending of cookies with the request and storing any cookies returned in the response.
  - (BOOL)HTTPShouldHandleCookies;

  /// Returns the URL associated with the receiver.
  - (NSURL *)URL;

  /// Returns a dictionary of the HTTP header fields associated with the receiver.
  - (NSDictionary *)allHTTPHeaderFields;

  /// Indicates whether the URL loading system assumes the host is HTTP/3 capable. This method returns the current assumption of the URL loading system regarding the server's HTTP capabilities.
  - (BOOL)assumesHTTP3Capable;

  /// Returns the cache policy associated with the receiver.
  - (NSURLRequestCachePolicy)cachePolicy;

  /// Initialises the reveiver with the specified URL and with the default cache policy (NSURLRequestUseProtocolCachePolicy) and a sixty second timeout.
  - (instancetype)initWithURL: (NSURL *)URL;

  /// Initialises the receiver with the specified URL, cachePolicy, and timeoutInterval.
  - (instancetype)initWithURL: (NSURL *)URL cachePolicy: (NSURLRequestCachePolicy)cachePolicy timeoutInterval: (NSTimeInterval)timeoutInterval;

  /// Returns the main document URL for the receiver. Currently unused. This is intended for use with frames and similar situations where a main document has a large number of subsidiary documents.
  - (NSURL *)mainDocumentURL;

  /// Returns the timeout interval associated with the receiver. This is a value in seconds specifying how long the load process may be inactive (waiting for data to arrive from the server) before the load is mconsidered to have failed due to a timeout.
  - (NSTimeInterval)timeoutInterval;

  /// Returns the value for a particular HTTP header field (by case insensitive comparison) or nil if no such header is set.
  - (NSString *)valueForHTTPHeaderField: (NSString *)field;

@end
