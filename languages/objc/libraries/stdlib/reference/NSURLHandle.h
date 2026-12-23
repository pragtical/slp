#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLHandle`. Include `<Foundation/Foundation.h>`.
@interface NSURLHandle : NSObject

  /// Returns the most recently registered NSURLHandle subclass that responds to +canInitWithURL: with YES. If there is no such subclass, returns nil.
  + (Class)URLHandleClassForURL: (NSURL*)url;

  /// Return a handle for the specified URL from the cache if possible. If the cache does not contain a matching handle, returns nil.
  + (NSURLHandle*)cachedHandleForURL: (NSURL*)url;

  /// Implemented by subclasses to say which URLs they can handle. This method is used to determine which subclasses can be used to handle a particular URL.
  + (BOOL)canInitWithURL: (NSURL*)url;

  /// Used to register a subclass as being available to handle URLs.
  + (void)registerURLHandleClass: (Class)urlHandleSubclass;

  /// Add a client object, making sure that it doesn't occur more than once. The client object will receive messages notifying it of events on the handle.
  - (void)addClient: (id <NSURLHandleClient>)client;

  /// Returns the resource data that is currently available for the handle. This may be a partially loaded resource or may be empty if no data has been loaded yet or the last load failed.
  - (NSData*)availableResourceData;

  /// This method should be called when a background load fails. The method passes the failure notification to the clients of the handle - so subclasses should call super's implementation at the end of their implementation of this method.
  - (void)backgroundLoadDidFailWithReason: (NSString*)reason;

  /// This method is called by when a background load begins. Subclasses should call super's implementation at the end of their implementation of this method.
  - (void)beginLoadInBackground;

  /// This method should be called to cancel a load currently in progress. The method calls -endLoadInBackground Subclasses should call super's implementation at the end of their implementation of this method.
  - (void)cancelLoadInBackground;

  /// Method called by subclasses during process of loading a resource. The base class maintains a copy of the data being read in and accumulates separate parts of the data.
  - (void)didLoadBytes: (NSData*)newData loadComplete: (BOOL)loadComplete;

  /// This method is called to stop any background loading process. -cancelLoadInBackground uses this method to cancel loading. Subclasses should call super's implementation at the end of their implementation of this method.
  - (void)endLoadInBackground;

  /// Returns the failure reason for the last failure to load the resource data.
  - (NSString*)failureReason;

  /// Flushes any cached resource data.
  - (void)flushCachedData;

  /// Initialises a handle with the specified URL. The flag determines whether the handle will cache resource data and respond to requests from equivalent URLs for the cached data.
  - (id)initWithURL: (NSURL*)url cached: (BOOL)cached;

  /// Starts (or queues) loading of the handle's resource data in the background (asynchronously). The default implementation uses loadInForeground - if this method is not overridden, loadInForeground MUST be.
  - (void)loadInBackground;

  /// Loads the handle's resource data in the foreground (synchronously). The default implementation starts a background load and waits for it to complete - if this method is not overridden, loadInBackground MUST be.
  - (NSData*)loadInForeground;

  /// Returns the property for the specified key, or nil if the key does not exist.
  - (id)propertyForKey: (NSString*)propertyKey;

  /// Returns the property for the specified key, but only if the handle does not need to do any work to retrieve it.
  - (id)propertyForKeyIfAvailable: (NSString*)propertyKey;

  /// Removes an object from them list of clients notified of resource loading events by the URL handle.
  - (void)removeClient: (id <NSURLHandleClient>)client;

  /// Returns the resource data belonging to the handle. Calls -loadInForeground if necessary. The GNUstep implementation treats an ftp: request for a directory as a request to list the names of the directory contents.
  - (NSData*)resourceData;

  /// GNUstep extension to turn on debug logging for a handle. Returns the previous debug setting for the handle. Implemented for http/https only.
  - (int)setDebug: (int)flag;

  /// GNUstep extension to turn on returning of complete http/https response even when the status code is not in the 200 to 299 success range. In particular, this is necessary if you want to handle redirects, since this implementation (for security reasons) does not automatically handle redirects. A redirect would be a failure, but enabling all return status codes allows you to submit a new request for the URL to which the redirect points.
  - (void)setReturnAll: (BOOL)flag;

  /// GNUstep extension to change the URL that the handle sends requests to. Implemented for http/https only.
  - (void)setURL: (NSURL*)newUrl;

  /// Returns the current status of the handle.
  - (NSURLHandleStatus)status;

  /// Writes resource data to the handle. Returns YES on success, NO on failure. The GNUstep implementation for file: writes the data directly to the local filesystem, and the return status reflects the result of that write operation. The GNUstep implementation for http: and https: sets the specified data as information to be POSTed to the URL next time it is loaded - so the method always returns YES. The GNUstep implementation for ftp: sets the specified data as information to be written to the URL next time it is loaded - so the method always returns YES.
  - (BOOL)writeData: (NSData*)data;

  /// Sets a property for handle. Returns YES on success, NO on failure. The GNUstep implementation sets the property as a header to be sent the next time the URL is loaded, and recognizes some special property keys which control the behavior of the next load.
  - (BOOL)writeProperty: (id)propertyValue forKey: (NSString*)propertyKey;

@end
