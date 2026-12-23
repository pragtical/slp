#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMutableURLRequest`. Include `<Foundation/Foundation.h>`.
@interface NSMutableURLRequest : NSURLRequest

  /// Appends the value to the specified header field, automatically inserting a comman field delimiter if necessary.
  - (void)addValue: (NSString *)value forHTTPHeaderField: (NSString *)field;

  /// Sets all the string values in the supplied headerFields dictionary as header values in the receiver. Non-string values are ignored.
  - (void)setAllHTTPHeaderFields: (NSDictionary *)headerFields;

  /// Sets whether the URL loading system should assume the host is HTTP/3 capable. This method configures the URL loading system's assumptions about the server's HTTP capabilities, optimizing the connection process if HTTP/3 is supported.
  - (void)setAssumesHTTP3Capable: (BOOL)capable;

  /// Sets the receiver's cache policy.
  - (void)setCachePolicy: (NSURLRequestCachePolicy)cachePolicy;

  /// Sets a flag to turn on low level debug logging for this request and the corresponding response. The previous vaue of the setting is returned.
  - (int)setDebug: (int)d;

  /// Sets a delegate object to override logging of low level I/O of the request as it is sent and the corresponding response as it arrives. The delegate object is not retained, so it is the responsibility of the caller to ensure that it persists until all I/O has completed. This has no effect unless debug is turned on, but if debug is turned on it permits the delegate to override the default behavior of writing the data to stderr.
  - (id<GSLogDelegate>)setDebugLogDelegate: (id<GSLogDelegate>)d;

  /// Sets the data to be sent as the body of the HTTP request. Clears any value previously set by -setHTTPBodyStream: or -setHTTPBody:
  - (void)setHTTPBody: (NSData *)data;

  /// Sets the request body to be the contents of the given stream. The stream should be unopened when it is set, and the load process for the request will open the stream and read its entire content forwarding it to the remote server. Clears any value previously set by -setHTTPBody: or -setHTTPBodyStream:
  - (void)setHTTPBodyStream: (NSInputStream *)inputStream;

  /// Sets the method of the receiver.
  - (void)setHTTPMethod: (NSString *)method;

  /// Sets a flag to say whether cookies should automatically be added to the request and whether cookies in the response should be used.
  - (void)setHTTPShouldHandleCookies: (BOOL)should;

  /// Sets the receiver's main document.
  - (void)setMainDocumentURL: (NSURL *)URL;

  /// Sets the receiver's timeout policy.
  - (void)setTimeoutInterval: (NSTimeInterval)seconds;

  /// Sets the receiver's URL
  - (void)setURL: (NSURL *)URL;

  /// Sets the value for the specified header field, replacing any previously set value. Setting a nil value deletes a previously set header field.
  - (void)setValue: (NSString *)value forHTTPHeaderField: (NSString *)field;

@end
