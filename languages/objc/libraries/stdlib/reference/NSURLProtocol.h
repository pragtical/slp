#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLProtocol`. Include `<Foundation/Foundation.h>`.
@interface NSURLProtocol : NSObject

  /// This method is called to decide whether a class can deal with the specified request. The abstract class implementation raises an exception.
  + (BOOL)canInitWithRequest: (NSURLRequest *)request;

  /// This method is called to decide whether a class can deal with the specified task. The abstract class implementation return NO.
  + (BOOL)canInitWithTask: (NSURLSessionTask*)task;

  /// Returns the 'canonical' version of the request. The canonical form is used to look up requests in the cache by checking for equality. The abnstract class implementation simply returns request.
  + (NSURLRequest *)canonicalRequestForRequest: (NSURLRequest *)request;

  /// Allows subclasses to provide access to proptocol specific properties, returning the property of request stored by the name key or nil if no property had been stored using that key in the request.
  + (id)propertyForKey: (NSString *)key inRequest: (NSURLRequest *)request;

  /// Registers the specified class so that it can be used to load requests. When the system is determining which class to use to handle a request it examines them in a most recently registered first order. The +canInitWithRequest: method is used to determine whether a class may be used to handle a particular request or not. Returns YES if registered (ie the class is an NSURLProtocol subclass), NO otherwise.
  + (BOOL)registerClass: (Class)protocolClass;

  /// Compares two requests for equivalence for caching purposes. The abstract class implementaton just uses [NSObject-isEqual:]
  + (BOOL)requestIsCacheEquivalent: (NSURLRequest *)a toRequest: (NSURLRequest *)b;

  /// Allows subclasses to provide a way to set protocol specific properties, setting the property named key to value in the request.
  + (void)setProperty: (id)value forKey: (NSString *)key inRequest: (NSMutableURLRequest *)request;

  /// Unregisters a class which was previously registered using the +registerClass: method.
  + (void)unregisterClass: (Class)protocolClass;

  /// Returns the cachedResponse of the receiver.
  - (NSCachedURLResponse *)cachedResponse;

  /// Returns the client associated with the receiver.
  - (id <NSURLProtocolClient>)client;

  /// Initialises the receiver with request, cachedResponse and client. The cachedResponse may be the result of a previous load of the request (in which case the protocol may validate and use it). The client is the object which receives messages about the progress of the load. This is retained by the protocl instance and is released once the last message has been sent to it.
  - (id)initWithRequest: (NSURLRequest *)request cachedResponse: (NSCachedURLResponse *)cachedResponse client: (id <NSURLProtocolClient>)client;

  /// Returns the request handled by the receiver.
  - (NSURLRequest *)request;

  /// Starts loading of a request.
  - (void)startLoading;

  /// Stops loading of a request (eg when the load is cancelled).
  - (void)stopLoading;

  /// Returns the task handled by the receiver.
  - (NSURLSessionTask *)task;

@end
