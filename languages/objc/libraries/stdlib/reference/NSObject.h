#import <Foundation/Foundation.h>

/// end of text ignored by autogsdoc
@interface NSObject

  /// Controls whether the NSKeyValueCoding methods may attempt to access instance variables directly. NSObject's implementation returns YES.
  + (BOOL)accessInstanceVariablesDirectly;

  /// Allocates a new instance of the receiver from the default zone, by invoking +allocWithZone: with NSDefaultMallocZone() as the zone argument. Returns the created instance.
  + (id)alloc;

  /// This is the basic method to create a new instance. It allocates a new instance of the receiver from the specified memory zone. Memory for an instance of the receiver is allocated; a pointer to this newly created instance is returned. All instance variables are set to 0. No initialization of the instance is performed apart from setup to be an instance of the correct class: it is your responsibility to initialize the instance by calling an appropriate init method. If you are not using ARC, it is also your responsibility to make sure the returned instance is destroyed when you finish using it, by calling the release method to destroy the instance directly, or by using autorelease and autorelease pools. You do not normally need to override this method in subclasses, unless you are implementing a class which for some reasons silently allocates instances of another class (this is typically needed to implement class clusters and similar design schemes).
  + (id)allocWithZone: (NSZone *_Nullable)z;

  /// Specifies whether the class should send the notification methods of the NSKeyValueObserverNotification protocol when instances of the class receive messages to change the value for the key. The default implementation returns YES.
  + (BOOL)automaticallyNotifiesObserversForKey: (NSString*)aKey;

  /// Cancels any perform operations set up for the specified target in the current run loop.
  + (void)cancelPreviousPerformRequestsWithTarget: (id)obj;

  /// Cancels any perform operations set up for the specified target in the current loop, but only if the value of aSelector and argument with which the performs were set up match those supplied. Matching of the argument may be either by pointer equality or by use of the [NSObject-isEqual:] method.
  + (void)cancelPreviousPerformRequestsWithTarget: (id)obj selector: (SEL)s object: (id _Nullable)arg;

  /// Returns the receiver.
  + (Class)class;

  /// Sent during unarchiving to permit classes to substitute a different class for decoded instances of themselves. Default implementation returns the receiver. Overrides the mappings set up within the receiver.
  + (Class)classForKeyedUnarchiver;

  /// Enables runtime checking of retain/release/autorelease operations. Whenever either -autorelease or -release is called, the contents of any autorelease pools will be checked to see if there are more outstanding release operations than the objects retain count. In which case an exception is raised to say that the object is released too many times. Beware , since this feature entails examining all active autorelease pools every time an object is released or autoreleased, it can cause a massive performance degradation ... it should only be enabled for debugging. When you are having memory allocation problems, it may make more sense to look at the memory allocation debugging functions documented in NSDebug.h, or use the NSZombie features.
  + (void)enableDoubleReleaseCheck: (BOOL)enable;

  /// This message is automatically sent to a class by the runtime. It is sent once for each class, just before the class is used for the first time (excluding any automatic call to +load by the runtime). The message is sent in a thread-safe manner ... other threads may not call methods of the class until +initialize has finished executing. If the class has a superclass, its implementation of +initialize is called first. If the class does not implement +initialize then the implementation in the closest superclass may be called. This means that +initialize may be called more than once, and the recommended way to handle this by using the if (self == [classname class]) conditional to check whether the method is being called for a subclass. You should never call +initialize yourself ... let the runtime do it. You can implement +initialize in your own class if you need to. NSObject's implementation handles essential root object and base library initialization. It should be safe to call [super initialize] in your implementation of +initialize.
  + (void)initialize;

  /// Returns a pointer to the C function implementing the method used to respond to messages with aSelector by instances of the receiving class. Raises NSInvalidArgumentException if given a null selector.
  + (IMP _Nullable)instanceMethodForSelector: (SEL)aSelector;

  /// Returns a pointer to the C function implementing the method used to respond to messages with aSelector which are sent to instances of the receiving class. Raises NSInvalidArgumentException if given a null selector.
  + (NSMethodSignature *_Nullable)instanceMethodSignatureForSelector: (SEL)aSelector;

  /// Returns a flag to say if instances of the receiver class will respond to the specified selector. This ignores situations where a subclass implements -forwardInvocation: to respond to selectors not normally handled ... in these cases the subclass may override this method to handle it. If given a null selector, raises NSInvalidArgumentException when in MacOS-X compatibility more, or returns NO otherwise.
  + (BOOL)instancesRespondToSelector: (SEL)aSelector;

  /// Returns YES if the receiver is aClass or a subclass of aClass.
  + (BOOL)isSubclassOfClass: (Class)aClass;

  /// Returns a set of key paths for properties whose values affect the value of the specified dependentKey.
  + (NSSet*)keyPathsForValuesAffectingValueForKey: (NSString*)dependentKey;

  /// This method is automatically invoked on any class which implements it when the class is loaded into the runtime. It is also invoked on any category where the method is implemented when that category is loaded into the runtime. The +load method is called directly by the runtime and you should never send a +load message to a class yourself. This method is called before the +initialize message is sent to the class, so you cannot depend on class initialisation having been performed, or upon other classes existing (apart from superclasses of the receiver, since +load is called on superclasses before it is called on their subclasses). As a gross generalisation, it is safe to use C code, including most ObjectiveC runtime functions within +load, but attempting to send messages to ObjectiveC objects is likely to fail. In GNUstep, this method is implemented for NSObject to perform some initialisation for the base library. If you implement +load for a class, don't call [super load] in your implementation.
  + (void)load;

  /// This method is a short-hand for alloc followed by init, that is, NSObject *object = [NSObject new]; is exactly the same as NSObject *object = [[NSObject alloc] init]; This is a general convention: all new... methods are supposed to return a newly allocated and initialized instance, as would be generated by an alloc method followed by a corresponding init... method. Please note that if you are not using ARC, this means that instances generated by the new... methods are not autoreleased, that is, you are responsible for releasing (autoreleasing) the instances yourself. So when you use new you typically do something like: NSMutableArray *array = AUTORELEASE ([NSMutableArray new]); You do not normally need to override new in subclasses, because if you override init (and optionally allocWithZone: if you really need), new will automatically use your subclass methods. You might need instead to define new new... methods specific to your subclass to match any init... specific to your subclass. For example, if your subclass defines an instance method initWithName: it might be handy for you to have a class method newWithName: which combines alloc and initWithName: . You would implement it as follows: + (id) newWithName: (NSString *)aName { return [[self alloc] initWithName: aName]; }
  + (id)new;

  /// Sets up the ObjC runtime so that the receiver is used wherever code calls for aClassObject to be used.
  + (void)poseAsClass: (Class)aClassObject;

  /// This method will be called when attempting to send a message a class that does not understand it. The class may install a new method for the given selector and return YES, otherwise it should return NO. Note: This method is only reliable when using the GNUstep runtime. If you require compatibility with the GCC runtime, you must also implement -forwardInvocation: with equivalent semantics. This will be considerably slower, but more portable.
  + (BOOL)resolveClassMethod: (SEL)name;

  /// This method will be called when attempting to send a message an instance that does not understand it. The class may install a new method for the given selector and return YES, otherwise it should return NO. Note: This method is only reliable when using the GNUstep runtime. If you require compatibility with the GCC runtime, you must also implement -forwardInvocation: with equivalent semantics. This will be considerably slower, but more portable.
  + (BOOL)resolveInstanceMethod: (SEL)name;

  /// Tells the observing system that when NSKeyValueObserverNotification protocol messages are sent for any key in the triggerKeys array, they should also be sent for dependentKey.
  + (void)setKeys: (NSArray*)triggerKeys triggerChangeNotificationsForDependentKey: (NSString*)dependentKey GS_DEPRECATED;

  /// Sets the version number of the receiving class. Should be nonnegative.
  + (void)setVersion: (NSInteger)aVersion;

  /// Sets whether newly created lock objects (NSCondition, NSConditionLock, NSLock, NSRecursiveLock but NOT NSDistributedLock) should be created so that their use by threads is traced and deadlocks can be detected. Returns the old value of the setting.
  + (BOOL)shouldCreateTraceableLocks: (BOOL)shouldTrace;

  /// Creates and returns a single autoreleased traced condition.
  + (NSCondition*)tracedCondition;

  /// Creates and returns a single autoreleased traced condition lock.
  + (NSConditionLock*)tracedConditionLockWithCondition: (NSInteger)value;

  /// Creates and returns a single autoreleased traced lock.
  + (NSLock*)tracedLock;

  /// Creates and returns a single autoreleased traced recursive lock.
  + (NSRecursiveLock*)tracedRecursiveLock;

  /// Controls whether -storedValueForKey: and -takeStoredValue:forKey: may use the stored accessor mechanism. If not the calls get redirected to -valueForKey: and -takeValue:forKey: effectively changing the search order of private/public accessor methods and instance variables. NSObject's implementation returns YES.
  + (BOOL)useStoredAccessor;

  /// Returns the version number of the receiving class. This will default to a number assigned by the Objective C compiler if [NSObject -setVersion] has not been called.
  + (NSInteger)version;

  /// Some data has become available. Note that this does not mean that all data has become available, only that a chunk of data has arrived.
  - (void)URL: (NSURL*)sender resourceDataDidBecomeAvailable: (NSData*)newBytes;

  /// Loading of resource data has failed, for given human-readable reason.
  - (void)URL: (NSURL*)sender resourceDidFailLoadingWithReason: (NSString*)reason;

  /// Loading of resource data was cancelled by programmatic request (not an error).
  - (void)URLResourceDidCancelLoading: (NSURL*)sender;

  /// Loading of resource data is complete.
  - (void)URLResourceDidFinishLoading: (NSURL*)sender;

  /// Sent when encoding of anObject has completed except in the case of conditional encoding.
  - (void)archiver: (NSKeyedArchiver*)anArchiver didEncodeObject: (id)anObject;

  /// Sent when anObject is about to be encoded (or conditionally encoded) and provides the receiver with an opportunity to change the actual object stored into the archive by returning a different value (otherwise it should return anObject). The method is not called for encoding of nil or for encoding of any object for which has already been called. The method is called after the -replacementObjectForKeyedArchiver: method.
  - (id)archiver: (NSKeyedArchiver*)anArchiver willEncodeObject: (id)anObject;

  /// Sent whenever object replacement occurs during encoding, either by the -replacementObjectForKeyedArchiver: method or because the delegate has returned a changed value using the -archiver:willEncodeObject: method.
  - (void)archiver: (NSKeyedArchiver*)anArchiver willReplaceObject: (id)anObject withObject: (id)newObject;

  /// Sent when the encoding process is complete.
  - (void)archiverDidFinish: (NSKeyedArchiver*)anArchiver;

  /// Sent when the encoding process is about to finish.
  - (void)archiverWillFinish: (NSKeyedArchiver*)anArchiver;

  /// Returns the attribute keys supplied by the object for the receivers class.
  - (NSArray*)attributeKeys;

  /// This is not an NSConnection method, but is a method that may be implemented by the delegate of an NSConnection object. If the delegate implements this method, the NSConnection will invoke the method for every message request or reply it receives from the remote NSConnection. The delegate should use the authentication data to check all the NSData objects in the components array (ignoring NSPort objects), and return YES if they are valid, NO otherwise. If the method returns NO then an NSFailedAuthentication exception will be raised. In GNUstep the components array is mutable, allowing you to replace the NSData objects with your own version.
  - (BOOL)authenticateComponents: (NSMutableArray*)components withData: (NSData*)authenticationData;

  /// This is not an NSConnection method, but is a method that may be implemented by the delegate of an NSConnection object. If the delegate implements this method, the NSConnection will invoke the method for every message request to reply it sends to the remote NSConnection. The delegate should generate authentication data by examining all the NSData objects in the components array (ignoring NSPort objects), and return the authentication data that can be used by the remote NSConnection. If the method returns nil then an NSGenericException exception will be raised. In GNUstep the components array is mutable, allowing you to replace the NSData objects with your own version.
  - (NSData*)authenticationDataForComponents: (NSMutableArray*)components;

  /// Returns an auto-accessing proxy for the given object. This proxy sends a -beginContentAccess message to the receiver when it is created and an -endContentAccess message when it is destroyed. This prevents an object that implements the NSDiscardableContent protocol from having its contents discarded for as long as the proxy exists. On systems using the GNUstep runtime, messages send to the proxy will be slightly slower than direct messages. With the GCC runtime, they will be approximately two orders of magnitude slower. The GNUstep runtime, therefore, is strongly recommended for code calling this method.
  - (id)autoContentAccessingProxy;

  /// Called after the receiver has been created by decoding some sort of archive. Returns self. Subclasses may override this to perform some special initialisation upon being decoded.
  - (id)awakeAfterUsingCoder: (NSCoder*)aDecoder NS_REPLACES_RECEIVER;

  /// Returns the object for the receivers class.
  - (NSClassDescription*)classDescription;

  /// Override to substitute class when an instance is being archived by an [NSArchiver]. Default implementation returns -classForCoder.
  - (Class)classForArchiver;

  /// Override to substitute class when an instance is being serialized by an [NSCoder]. Default implementation returns [self class] (no substitution).
  - (Class)classForCoder;

  /// This message is sent to objects being encoded, to allow them to choose to be encoded a different class. If this returns nil it is treated as if it returned the class of the object. After this method is applied, any class name mapping set in the archiver is applied to its result. The default implementation returns the result of the -classForArchiver method.
  - (Class)classForKeyedArchiver;

  /// Must return the class that will be created on the remote side of the connection. If the class to be created is not the same as that of the object returned by replacementObjectForPortCoder: then the class must be capable of recognising the object it actually gets in its initWithCoder: method. The default operation is to return NSDistantObject unless the object is being sent bycopy, in which case the objects actual class is returned. To force bycopy operation the object should return its own class.
  - (Class)classForPortCoder;

  /// Returns the name of the class of the receiving object by using the NSStringFromClass() function. This is a MacOS-X addition for apple scripting, which is also generally useful.
  - (NSString*)className;

  /// Instructs the delegate that authentication for challenge has been cancelled for the request loading on connection.
  - (void)connection: (NSURLConnection *)connection didCancelAuthenticationChallenge: (NSURLAuthenticationChallenge *)challenge;

  /// Called when an NSURLConnection has failed to load successfully.
  - (void)connection: (NSURLConnection *)connection didFailWithError: (NSError *)error;

  /// Called when an authentication challenge is received ... the delegate should send -useCredential:forAuthenticationChallenge: or -continueWithoutCredentialForAuthenticationChallenge: or -cancelAuthenticationChallenge: to the challenge sender when done.
  - (void)connection: (NSURLConnection *)connection didReceiveAuthenticationChallenge: (NSURLAuthenticationChallenge *)challenge;

  /// Called when content data arrives during a load operations ... this may be incremental or may be the compolete data for the load.
  - (void)connection: (NSURLConnection *)connection didReceiveData: (NSData *)data;

  /// Called when enough information to build a NSURLResponse object has been received.
  - (void)connection: (NSURLConnection *)connection didReceiveResponse: (NSURLResponse *)response;

  /// This is not an NSConnection method, but is a method that may be implemented by the delegate of an NSConnection object. If the delegate implements this method, it will be called whenever a new NSConnection is created that has this NSConnection as its parent. The delegate may take this opportunity to adjust the configuration of the new connection and may return a boolean value to tell the parent whether the creation of the new connection is to be permitted or not.
  - (BOOL)connection: (NSConnection*)parent shouldMakeNewConnection: (NSConnection*)newConnection;

  /// Called with the cachedResponse to be stored in the cache. The delegate can inspect the cachedResponse and return a modified copy if if wants changed to what whill be stored. If it returns nil, nothing will be stored in the cache.
  - (NSCachedURLResponse *)connection: (NSURLConnection *)connection willCacheResponse: (NSCachedURLResponse *)cachedResponse;

  /// Informs the delegate that the connection must change the URL of the request in order to continue with the load operation. This allows the delegate to ionspect and/or modify a copy of the request before the connection continues loading it. Normally the delegate can return the request unmodifield. The redirection can be rejectected by the delegate calling -cancel or returning nil. Cancelling the load will simply stop it, but returning nil will cause it to complete with a redirection failure. As a special case, this method may be called with a nil response, indicating a change of URL made internally by the system rather than due to a response from the server.
  - (NSURLRequest *)connection: (NSURLConnection *)connection willSendRequest: (NSURLRequest *)request redirectResponse: (NSURLResponse *)response;

  /// Called when an NSURLConnection has finished loading successfully.
  - (void)connectionDidFinishLoading: (NSURLConnection *)connection;

  /// Creates and returns a copy of the receiver by calling -copyWithZone: passing NSDefaultMallocZone()
  - (id)copy;

  /// Copies a scripting value and sets the supplied properties on the copies.
  - (id)copyScriptingValue: (id)value forKey: (NSString *)key withProperties: (NSDictionary *)properties;

  /// Deallocates the receiver by calling NSDeallocateObject() with self as the argument. You should normally call the superclass implementation of this method when you override it in a subclass, or the memory occupied by your object will not be released. NSObject 's implementation of this method destroys the receiver, by returning the memory allocated to the receiver to the system. After this method has been called on an instance, you must not refer the instance in any way, because it does not exist any longer. If you do, it is a bug and your program might even crash with a segmentation fault. If you have turned on the debugging facilities for instance allocation, NSObject 's implementation of this method will also update the various counts and monitors of allocated instances (see the GSDebugAllocation... functions for more info). Normally you are supposed to manage the memory taken by objects by using the high level interface provided by the retain , release and autorelease methods (or better by the corresponding macros RETAIN , RELEASE and AUTORELEASE ), and by autorelease pools and such; whenever the release/autorelease mechanism determines that an object is no longer needed (which happens when its retain count reaches 0), it will call the dealloc method to actually deallocate the object. This means that normally, you should not need to call dealloc directly as the gnustep base library automatically calls it for you when the retain count of an object reaches 0. Because the dealloc method will be called when an instance is being destroyed, if instances of your subclass use objects or resources (as it happens for most useful classes), you must override dealloc in subclasses to release all objects and resources which are used by the instance, otherwise these objects and resources would be leaked. In the subclass implementation, you should first release all your subclass specific objects and resources, and then invoke super's implementation (which will do the same, and so on up in the class hierarchy to NSObject 's implementation, which finally destroys the object). Here is an example of the implementation of dealloc for a subclass whose instances have a single instance variable name which needs to be released when an instance is deallocated: - (void) dealloc { RELEASE (name); [super dealloc]; } dealloc might contain code to release not only objects, but also other resources, such as open files, network connections, raw memory allocated in other ways, etc. If you have allocated the memory using a non-standard mechanism, you will not call the superclass (NSObject) implementation of the method as you will need to handle the deallocation specially. In some circumstances, an object may wish to prevent itself from being deallocated, it can do this simply be refraining from calling the superclass implementation.
  - (void)dealloc;

  /// Returns a dictionary built from values obtained for the specified keys. By default this is derived by calling -valueForKey: for each key. Any nil values obtained are represented by an [NSNull] instance.
  - (NSDictionary*)dictionaryWithValuesForKeys: (NSArray*)keys;

  /// Raises an invalid argument exception providing information about the receivers inability to handle aSelector.
  - (void)doesNotRecognizeSelector: (SEL)aSelector;

  /// Called when it's time to establish a name for the downloaded file ... the delegate may decide a name by inspecting the response. The delegate should call -setDestination:allowOverwrite: to set the filename to be used.
  - (void)download: (NSURLDownload *)download decideDestinationWithSuggestedFilename: (NSString *)filename;

  /// Called when authentication of a request is cancelled.
  - (void)download: (NSURLDownload *)download didCancelAuthenticationChallenge: (NSURLAuthenticationChallenge *)challenge;

  /// Called when the download has created the downloaded file.
  - (void)download: (NSURLDownload *)download didCreateDestination: (NSString *)path;

  /// Called when the download fails.
  - (void)download: (NSURLDownload *)download didFailWithError: (NSError *)error;

  /// Called when an authentication challenge is received. The delegate should send -useCredential:forAuthenticationChallenge: or -continueWithoutCredentialForAuthenticationChallenge: or -cancel to the connection sender when done.
  - (void)download: (NSURLDownload *)download didReceiveAuthenticationChallenge: (NSURLAuthenticationChallenge *)challenge;

  /// Called when some data has been received.
  - (void)download: (NSURLDownload *)download didReceiveDataOfLength: (NSUInteger)length;

  /// Called when a response is received. Multiple responses may be received on the same download (eg with server push) and the delegate should be prepared to treat each separately.
  - (void)download: (NSURLDownload *)download didReceiveResponse: (NSURLResponse *)response;

  /// Called if the download file is encoded ... the delegate should return YES if the downloaded data is to be decoded, NO otherwise.
  - (BOOL)download: (NSURLDownload *)download shouldDecodeSourceDataOfMIMEType: (NSString *)encodingType;

  /// Called when a download is resuming from previously stored data and a response has been received from the server. The startingBytes is the offset from which the downloaded data will actually commence ... and may be zero if the entire download must be redone.
  - (void)download: (NSURLDownload *)download willResumeWithResponse: (NSURLResponse *)response fromByte: (long long)startingByte;

  /// Called if a new request has to be sent due to redirection. Must return the request argument (or a modified copy of it) to have the process continue.
  - (NSURLRequest *)download: (NSURLDownload *)download willSendRequest: (NSURLRequest *)request redirectResponse: (NSURLResponse *)redirectResponse;

  /// Called immediately once the download has started.
  - (void)downloadDidBegin: (NSURLDownload *)download;

  /// Called when the download completes after having received all data.
  - (void)downloadDidFinish: (NSURLDownload *)download;

  /// Logs a message. Deprecated. Use NSLog() in new code.
  - (id)error:(const char *)aString, ...;

  /// When an error occurs during a copy or move operation, the file manager will send this message to the handler, and will use the return value to determine whether the operation should proceed. If the method returns YES then the operation will proceed after the error, if it returns NO then it will be aborted. If the handler does not implement this method it will be treated as if it returns NO. The error dictionary contains the following "Error" contains a description of the error. "Path" contains the path that is being processed when an error occurred. If an error occurs during an operation involving two files, like copying, and it is not clear which file triggers the error it will default to the source file. "FromPath" (Optional) contains the path involved in reading. "ToPath" (Optional) contains the path involved in writing. Note that the FromPath is a GNUstep extension. Also the FromPath and ToPath are filled in when appropriate. So when copying a file they will typically both have a value and when reading only FromPath .
  - (BOOL)fileManager: (NSFileManager*)fileManager shouldProceedAfterError: (NSDictionary*)errorDictionary;

  /// The file manager sends this method to the handler immediately before performing part of a directory move or copy operation. This provides the handler object with information it can use in the event of an error, to decide whether processing should proceed after the error.
  - (void)fileManager: (NSFileManager*)fileManager willProcessPath: (NSString*)path;

  /// On a system which performs garbage collection, you should implement this method to execute code when the receiver is collected. You must not call this method yourself (except when a subclass calls the superclass method within its own implementation).
  - (void)finalize;

  /// This method is called automatically to handle a message sent to the receiver for which the receivers class has no method. The default implementation calls -doesNotRecognizeSelector:
  - (void)forwardInvocation: (NSInvocation*)anInvocation;

  /// If an object does not understand a message, it may delegate it to another object. Returning nil indicates that forwarding should not take place. The default implementation of this returns nil, but care should be taken when subclassing NSObject subclasses and overriding this method that the superclass implementation is called if returning nil. Note: This method is only reliable when using the GNUstep runtime and code compiled with clang. If you require compatibility with GCC and the GCC runtime, you must also implement -forwardInvocation: with equivalent semantics. This will be considerably slower, but more portable.
  - (id _Nullable)forwardingTargetForSelector: (SEL)aSelector;

  /// Subclasses of NSPort send this message to their delegate on receipt of a port message.
  - (void)handlePortMessage: (NSPortMessage*)aMessage;

  /// Deprecated ... use -valueForUndefinedKey: instead.
  - (id)handleQueryWithUnboundKey: (NSString*)aKey;

  /// Deprecated, use -setValue:forUndefinedKey: instead.
  - (void)handleTakeValue: (id)anObject forUnboundKey: (NSString*)aKey;

  /// Initialises the receiver. The NSObject implementation calls GSDebugAllocationAdd() and returns self. If you have turned on debugging of object allocation (by calling the GSDebugAllocationActive function), GSDebugAllocationAdd() will update the various debugging counts and monitors of allocated objects, which you can access using the GSDebugAllocation... functions.
  - (id)init;

  /// Returns the inverse relationship keys supplied by the object for the receivers class.
  - (NSString*)inverseForRelationshipKey: (NSString*)aKey;

  /// An old fashioned synonym for -connection:shouldMakeNewConnection: - don't use this.
  - (BOOL)makeNewConnection: (NSConnection*)newConnection sender: (NSConnection*)parent;

  /// Returns a pointer to the C function implementing the method used to respond to messages with aSelector. Raises NSInvalidArgumentException if given a null selector.
  - (IMP _Nullable)methodForSelector: (SEL)aSelector;

  /// Returns the method signature describing how the receiver would handle a message with aSelector. Returns nil if given a null selector.
  - (NSMethodSignature *_Nullable)methodSignatureForSelector: (SEL)aSelector;

  /// Returns a mutable array value for a given key. This method: Searches the receiver for methods matching the patterns insertObject:in<Key>AtIndex: and removeObjectFrom<Key>AtIndex:. If both methods are found, each message sent to the proxy array will result in the invocation of one or more of these methods. If replaceObjectIn<Key>AtIndex:withObject: is also found in the receiver it will be used when appropriate for better performance. If the set of methods is not found, searches the receiver for a the method set<Key>:. Each message sent to the proxy array will result in the invocation of set<Key>: If the previous do not match, and accessInstanceVariablesDirectly returns YES, searches for an instance variable matching _<key> or <key> (in that order). If the instance variable is found, messages sent to the proxy object will be forwarded to the instance variable. If none of the previous are found, raises an NSUndefinedKeyException
  - (NSMutableArray*)mutableArrayValueForKey: (NSString*)aKey;

  /// Returns a mutable array value for the given key path.
  - (NSMutableArray*)mutableArrayValueForKeyPath: (NSString*)aKey;

  /// Creates and returns a mutable copy of the receiver by calling -mutableCopyWithZone: passing NSDefaultMallocZone().
  - (id)mutableCopy;

  /// Returns a mutable set value for a given key. This method: Searches the receiver for methods matching the patterns add<Key>Object:, remove<Key>Object:, add<Key>:, and remove<Key>:, which correspond to the NSMutableSet methods addObject:, removeObject:, unionSet:, and minusSet:, respectively. If at least one addition and one removal method are found, each message sent to the proxy set will result in the invocation of one or more of these methods. If intersect<Key>: or set<Key>: is also found in the receiver, the method(s) will be used when appropriate for better performance. If the set of methods is not found, searches the receiver for a the method set<Key>:. Each message sent to the proxy set will result in the invocation of set<Key>: If the previous do not match, and accessInstanceVariablesDirectly returns YES, searches for an instance variable matching _<key> or <key> (in that order). If the instance variable is found, messages sent to the proxy object will be forwarded to the instance variable. If none of the previous are found, raises an NSUndefinedKeyException
  - (NSMutableSet*)mutableSetValueForKey: (NSString *)aKey;

  /// Returns a mutable set value for the given key path.
  - (NSMutableSet*)mutableSetValueForKeyPath: (NSString*)aKey;

  /// Notifies the delegate that the service, which must have been published with option NSNetServiceListenForConnections, received a new connection. In order to communicate with the connecting client, you must -open the streams and schedule them with a runloop. To reject a connection, just -open and immediately -close both streams.
  - (void)netService: (NSNetService *) sender didAcceptConnectionWithInputStream: (NSInputStream *) inputStream outputStream: (NSOutputStream *)outputStream;

  /// Notifies the delegate that the service could not get published. See also: [NSNetService-publish]
  - (void)netService: (NSNetService *) sender didNotPublish: (NSDictionary *) errorDict;

  /// Notifies the delegate that the service could not get resolved. See also: [NSNetService-resolveWithTimeout:]
  - (void)netService: (NSNetService *) sender didNotResolve: (NSDictionary *) errorDict;

  /// Notifies the delegate that the TXT record has been updated. See also: [NSNetService-startMonitoring] [NSNetService-stopMonitoring]
  - (void)netService: (NSNetService *) sender didUpdateTXTRecordData: (NSData *) data;

  /// Notifies the delegate that a domain was found. See also: [NSNetServiceBrowser-searchForBrowsableDomains] [NSNetServiceBrowser-searchForRegistrationDomains]
  - (void)netServiceBrowser: (NSNetServiceBrowser *) aNetServiceBrowser didFindDomain: (NSString *) domainString moreComing: (BOOL) moreComing;

  /// Notifies the delegate that a service was found. See also: [NSNetServiceBrowser-searchForServicesOfType:inDomain:]
  - (void)netServiceBrowser: (NSNetServiceBrowser *) aNetServiceBrowser didFindService: (NSNetService *) aNetService moreComing: (BOOL) moreComing;

  /// Notifies the delegate that the search was unsuccessful. See also: -netServiceBrowserWillSearch:
  - (void)netServiceBrowser: (NSNetServiceBrowser *) aNetServiceBrowser didNotSearch: (NSDictionary *) errorDict;

  /// Notifies the delegate that a domain has become unavailable. See also:
  - (void)netServiceBrowser: (NSNetServiceBrowser *) aNetServiceBrowser didRemoveDomain: (NSString *) domainString moreComing: (BOOL) moreComing;

  /// Notifies the delegate that a service has become unavailable. See also:
  - (void)netServiceBrowser: (NSNetServiceBrowser *) aNetServiceBrowser didRemoveService: (NSNetService *) aNetService moreComing: (BOOL) moreComing;

  /// Notifies the delegate that the search was stopped. See also: [NSNetServiceBrowser-stop]
  - (void)netServiceBrowserDidStopSearch: (NSNetServiceBrowser *)aNetServiceBrowser;

  /// Notifies the delegate that the search is about to begin. See also: -netServiceBrowser:didNotSearch:
  - (void)netServiceBrowserWillSearch: (NSNetServiceBrowser *)aNetServiceBrowser;

  /// Notifies the delegate that the service was successfully published. See also: [NSNetService-publish]
  - (void)netServiceDidPublish: (NSNetService *) sender;

  /// Notifies the delegate that the service was resolved. See also: [NSNetService-resolveWithTimeout:]
  - (void)netServiceDidResolveAddress: (NSNetService *) sender;

  /// Notifies the delegate that the request was stopped. See also: [NSNetService-stop]
  - (void)netServiceDidStop: (NSNetService *) sender;

  /// Notifies the delegate that the network is ready to publish the service. See also: [NSNetService-publish]
  - (void)netServiceWillPublish: (NSNetService *) sender;

  /// Notifies the delegate that the network is ready to resolve the service. See also: [NSNetService-resolveWithTimeout:]
  - (void)netServiceWillResolve: (NSNetService *) sender;

  /// Creates a scriptable object with the supplied contents and properties.
  - (id)newScriptingObjectOfClass: (Class)objectClass forValueForKey: (NSString *)key withContentsValue: (id)contentsValue properties: (NSDictionary *)properties;

  /// Returns a reference to the observation information for the receiver as stored using the -setObservationInfo: method. The default implementation returns information from a global table.
  - (void*)observationInfo;

  /// Called on completion of the whole operation. This notifies the delegate that the entire operation has completed, but provides no information about whether the operation did its job successfully or not.
  - (void)operationCompleted;

  /// Called when the start of an element is encountered in the document, this provides the name of the element, a dictionary containing the attributes (if any) and (where namespaces are used) the namespace information for the element.
  - (void)parser: (NSXMLParser*)aParser didStartElement: (NSString*)anElementName namespaceURI: (NSString*)aNamespaceURI qualifiedName: (NSString*)aQualifierName attributes: (NSDictionary*)anAttributeDict;

  /// Called when parsing ends.
  - (void)parserDidEndDocument: (NSXMLParser*)aParser;

  /// Called when parsing begins.
  - (void)parserDidStartDocument: (NSXMLParser*)aParser;

  /// Invokes -performSelector:onThread:withObject:waitUntilDone:modes: using the supplied arguments and an array containing common modes. These modes consist of NSRunLoopMode, NSConnectionreplyMode, and if in an application, the NSApplication modes.
  - (void)performSelector: (SEL)aSelector onThread: (NSThread*)aThread withObject: (id)anObject waitUntilDone: (BOOL)aFlag;

  /// This method performs aSelector on the receiver, passing anObject as an argument, but does so in the specified thread. The receiver and anObject are both retained until the method is performed. The selector is performed when the runloop of aThread next runs in one of the modes specified in anArray. Where this method has been called more than once before the runloop of the thread runs in the required mode, the order in which the operations in the thread is done is the same as that in which they were added using this method. If there are no modes in anArray, the method has no effect and simply returns immediately. The argument aFlag specifies whether the method should wait until the selector has been performed before returning. NB. This method does not cause the runloop of aThread to be run ... so if the runloop is not executed by some code in aThread, the thread waiting for the perform to complete will block forever. As a special case, if aFlag == YES and the current thread is aThread, the modes array is ignored and the selector is performed immediately. This behavior is necessary to avoid the current thread being blocked by waiting for a perform which will never happen because the runloop is not executing.
  - (void)performSelector: (SEL)aSelector onThread: (NSThread*)aThread withObject: (id)anObject waitUntilDone: (BOOL)aFlag modes: (NSArray*)anArray;

  /// Sets given message to be sent to this instance after given delay, in any run loop mode. See [NSRunLoop].
  - (void)performSelector: (SEL)s withObject: (id _Nullable)arg afterDelay: (NSTimeInterval)seconds;

  /// Sets given message to be sent to this instance after given delay, in given run loop modes. See [NSRunLoop].
  - (void)performSelector: (SEL)s withObject: (id _Nullable)arg afterDelay: (NSTimeInterval)seconds inModes: (NSArray*)modes;

  /// Creates and runs a new background thread sending aSelector to the receiver and passing anObject (which may be nil) as the argument.
  - (void)performSelectorInBackground: (SEL)aSelector withObject: (id)anObject;

  /// Invokes -performSelectorOnMainThread:withObject:waitUntilDone:modes: using the supplied arguments and an array containing common modes. These modes consist of NSRunLoopMode, NSConnectionReplyMode, and if in an application, the NSApplication modes.
  - (void)performSelectorOnMainThread: (SEL)aSelector withObject: (id)anObject waitUntilDone: (BOOL)aFlag;

  /// This method performs aSelector on the receiver, passing anObject as an argument, but does so in the main thread of the program. The receiver and anObject are both retained until the method is performed. The selector is performed when the runloop of the main thread next runs in one of the modes specified in anArray. Where this method has been called more than once before the runloop of the main thread runs in the required mode, the order in which the operations in the main thread is done is the same as that in which they were added using this method. If there are no modes in anArray, the method has no effect and simply returns immediately. The argument aFlag specifies whether the method should wait until the selector has been performed before returning. NB. This method does not cause the runloop of the main thread to be run ... so if the runloop is not executed by some code in the main thread, the thread waiting for the perform to complete will block forever. As a special case, if aFlag == YES and the current thread is the main thread, the modes array is ignored and the selector is performed immediately. This behavior is necessary to avoid the main thread being blocked by waiting for a perform which will never happen because the runloop is not executing.
  - (void)performSelectorOnMainThread: (SEL)aSelector withObject: (id)anObject waitUntilDone: (BOOL)aFlag modes: (NSArray*)anArray;

  /// Override to substitute another object for this instance when being archived by given [NSArchiver]. Default implementation returns -replacementObjectForCoder:.
  - (id)replacementObjectForArchiver: (NSArchiver*)anArchiver;

  /// Override to substitute another object for this instance when being serialized by given [NSCoder]. Default implementation returns self .
  - (id)replacementObjectForCoder: (NSCoder*)anEncoder;

  /// This message is sent to objects being encoded, to allow them to choose to be encoded a different object by returning the alternative object. The default implementation returns the result of calling the -replacementObjectForArchiver: method with a nil argument. This is called only if no mapping has been set up in the archiver already.
  - (id)replacementObjectForKeyedArchiver: (NSKeyedArchiver*)archiver;

  /// This message is sent to an object about to be encoded for sending over the wire. The default action is to return an NSDistantObject which is a local proxy for the object unless the object is being sent bycopy, in which case the actual object is returned. To force bycopy, an object should return itself.
  - (id)replacementObjectForPortCoder: (NSPortCoder*)aCoder;

  /// Called by the run loop to find out whether it needs to block to wait for events for this watcher. The shouldTrigger flag is used to inform the run loop if it should immediately trigger a received event for the watcher. This may be removed in the next release!
  - (BOOL)runLoopShouldBlock: (BOOL*)shouldTrigger;

  /// Returns the receiver's scriptable properties.
  - (NSDictionary *)scriptingProperties;

  /// Evaluates an object specifier in the receiving container.
  - (id)scriptingValueForSpecifier: (NSScriptObjectSpecifier *)objectSpecifier;

  /// This method is invoked by the NSKeyValueCoding mechanism when an attempt is made to set an null value for a scalar attribute. This implementation raises an NSInvalidArgument exception. Subclasses my override this method to do custom handling. (E.g. setting the value to the equivalent of 0.)
  - (void)setNilValueForKey: (NSString*)aKey;

  /// Stores observation information for the receiver. By default this is done in a global table, but classes may implement storage in an instance variable or some other scheme (for improved performance).
  - (void)setObservationInfo: (void*)observationInfo;

  /// Sets the supplied scriptable properties of the receiver.
  - (void)setScriptingProperties: (NSDictionary *)properties;

  /// Sets the value if the attribute associated with the key in the receiver. The object is converted to a scalar attribute where applicable (and -setNilValueForKey: is called if a nil value is supplied). Tries to use a standard accessor of the form setKey: where 'Key' is the supplied argument with the first letter converted to uppercase. If the receiver's class allows +accessInstanceVariablesDirectly it continues with instance variables: _key _isKey key isKey Invokes -setValue:forUndefinedKey: if no accessor mechanism can be found and raises NSInvalidArgumentException if the accessor method doesn't take exactly one argument or the type is unsupported (e.g. structs). If the receiver expects a scalar value and the value supplied is the NSNull instance or nil, this method invokes -setNilValueForKey: .
  - (void)setValue: (id)anObject forKey: (NSString*)aKey;

  /// Retrieves the object returned by invoking -valueForKey: on the receiver with the first key component supplied by the key path. Then invokes -setValue:forKeyPath: recursively on the returned object with rest of the key path. The key components are delimited by '.'. If the key path doesn't contain any '.', this method simply invokes -setValue:forKey:.
  - (void)setValue: (id)anObject forKeyPath: (NSString*)aKey;

  /// Invoked when -setValue:forKey: / -takeStoredValue:forKey: are called with a key which can't be associated with an accessor method or instance variable. Subclasses may override this method to add custom handling. NSObject raises an NSUndefinedKeyException, with a userInfo dictionary containing NSTargetObjectUserInfoKey with the receiver an NSUnknownUserInfoKey with the supplied key entries. Called when the key passed to -setValue:forKey: cannot be used.
  - (void)setValue: (id)anObject forUndefinedKey: (NSString*)aKey;

  /// Uses -setValue:forKey: to place the values from aDictionary in the receiver.
  - (void)setValuesForKeysWithDictionary: (NSDictionary*)aDictionary;

  /// Called on completion of each item in a [GSOperation], after sending a message (making a target perform a selector). The result will be either the return value of that message, or the exception raised by that message. The delegate may return YES to indicate that processing of the operation as a whole should complete without proceding to any items after the one which just completed.
  - (BOOL)shouldStopOperation: (GSOperation*)op afterItemAt: (NSUInteger)index completedWith: (id)result;

  /// Not implemented
  - (NSRange)spellServer: (NSSpellServer *)sender checkGrammarInString: (NSString *)stringToCheck language: (NSString *)language details: (NSArray **)details;

  /// Forgets the given word in the user's dictionary for the given language.
  - (void)spellServer: (NSSpellServer *)sender didForgetWord: (NSString *)word inLanguage: (NSString *)language;

  /// Records the new word in the user's dictionary for the given language.
  - (void)spellServer: (NSSpellServer *)sender didLearnWord: (NSString *)word inLanguage: (NSString *)language;

  /// This method is called when the user begins spell checking the document. The parameters are: sender the spell server instance which invoked this method, stringToCheck this is the string which the spell service is going to attempt to find misspelled words in, language the language to check in, wordCount the number of words checked, and countOnly a flag which dictates if them method checks the spelling or just counts the words in the given string. Returns a range for any word it finds that is misspelled.
  - (NSRange)spellServer: (NSSpellServer *)sender findMisspelledWordInString: (NSString *)stringToCheck language: (NSString *)language wordCount: (int32_t *)wordCount countOnly: (BOOL)countOnly;

  /// Not implemented
  - (NSArray *)spellServer: (NSSpellServer *)sender suggestCompletionsForPartialWordRange: (NSRange)range inString: (NSString *)string language: (NSString *)language;

  /// Attempts to guess the correct spelling of word .
  - (NSArray *)spellServer: (NSSpellServer *)sender suggestGuessesForWord: (NSString *)word inLanguage: (NSString *)language;

  /// Returns the value associated with the supplied key as an object. Scalar attributes are converted to corresponding objects. Uses private accessors in favor of the public ones, if the receiver's class allows +useStoredAccessor. Otherwise this method invokes -valueForKey:. The search order is: Private accessor methods: _getKey _key If the receiver's class allows +accessInstanceVariablesDirectly it continues with instance variables: _key key Public accessor methods: getKey key Invokes -handleTakeValue:forUnboundKey: if no accessor mechanism can be found and raises NSInvalidArgumentException if the accessor method takes takes any arguments or the type is unsupported (e.g. structs).
  - (id)storedValueForKey: (NSString*)aKey;

  /// Returns the super class from which the receivers class was derived.
  - (Class _Nullable)superclass;

  /// Sets the value associated with the supplied in the receiver. The object is converted to the scalar attribute where applicable. Uses the private accessors in favor of the public ones, if the receiver's class allows +useStoredAccessor . Otherwise this method invokes -takeValue:forKey: . The search order is: Private accessor methods: _setKey: If the receiver's class allows accessInstanceVariablesDirectly it continues with instance variables: _key key Public accessor methods: setKey: Invokes -handleTakeValue:forUnboundKey: if no accessor mechanism can be found and raises NSInvalidArgumentException if the accessor method doesn't take exactly one argument or the type is unsupported (e.g. structs). If the receiver expects a scalar value and the value supplied is the NSNull instance or nil, this method invokes -unableToSetNilForKey: .
  - (void)takeStoredValue: (id)anObject forKey: (NSString*)aKey;

  /// Iterates over the dictionary invoking -takeStoredValue:forKey: on the receiver for each key-value pair, converting NSNull to nil.
  - (void)takeStoredValuesFromDictionary: (NSDictionary*)aDictionary;

  /// Sets the value if the attribute associated with the key in the receiver. The object is converted to a scalar attribute where applicable. Uses the public accessors in favor of the private ones. The search order is: Accessor methods: setKey: _setKey: If the receiver's class allows +accessInstanceVariablesDirectly it continues with instance variables: key _key Invokes -handleTakeValue:forUnboundKey: if no accessor mechanism can be found and raises NSInvalidArgumentException if the accessor method doesn't take exactly one argument or the type is unsupported (e.g. structs). If the receiver expects a scalar value and the value supplied is the NSNull instance or nil, this method invokes -unableToSetNilForKey: . Deprecated ... use -setValue:forKey: instead.
  - (void)takeValue: (id)anObject forKey: (NSString*)aKey;

  /// Retrieves the object returned by invoking -valueForKey: on the receiver with the first key component supplied by the key path. Then invokes -takeValue:forKeyPath: recursively on the returned object with rest of the key path. The key components are delimited by '.'. If the key path doesn't contain any '.', this method simply invokes -takeValue:forKey:. Deprecated ... use -setValue:forKeyPath: instead.
  - (void)takeValue: (id)anObject forKeyPath: (NSString*)aKey;

  /// Iterates over the dictionary invoking -takeValue:forKey: on the receiver for each key-value pair, converting NSNull to nil. Deprecated ... use -setValuesForKeysWithDictionary: instead.
  - (void)takeValuesFromDictionary: (NSDictionary*)aDictionary;

  /// Returns the to many relationship keys supplied by the object for the receivers class.
  - (NSArray*)toManyRelationshipKeys;

  /// Returns the to one relationship keys supplied by the object for the receivers class.
  - (NSArray*)toOneRelationshipKeys;

  /// Deprecated ... use -setNilValueForKey: instead.
  - (void)unableToSetNilForKey: (NSString*)aKey;

  /// Sent if the named class is not available during decoding. The value of aName is the class name being decoded (after any name mapping has been applied). The classNames array contains the original name of the class encoded in the archive, and is followed by each of its superclasses in turn. The delegate may either return a class object for the unarchiver to use to continue decoding, or may return nil to abort the decoding process.
  - (Class)unarchiver: (NSKeyedUnarchiver*)anUnarchiver cannotDecodeObjectOfClassName: (NSString*)aName originalClasses: (NSArray*)classNames;

  /// Sent when anObject is decoded. The receiver may return either anObject or some other object (including nil). If a value other than anObject is returned, it is used to replace anObject.
  - (id)unarchiver: (NSKeyedUnarchiver*)anUnarchiver didDecodeObject: (id) NS_CONSUMED anObject NS_RETURNS_RETAINED;

  /// Sent whenever object replacement occurs during decoding, eg by the -replacementObjectForKeyedArchiver: method.
  - (void)unarchiver: (NSKeyedUnarchiver*)anUnarchiver willReplaceObject: (id)anObject withObject: (id)newObject;

  /// Sent when unarchiving is about to complete.
  - (void)unarchiverDidFinish: (NSKeyedUnarchiver*)anUnarchiver;

  /// Sent when unarchiving has been completed.
  - (void)unarchiverWillFinish: (NSKeyedUnarchiver*)anUnarchiver;

  /// Returns a boolean indicating whether the object pointed to by aValue is valid for setting as an attribute of the receiver using the name aKey. On success (YES response) it may return a new value to be used in aValue. On failure (NO response) it may return an error in anError. The method works by calling a method of the receiver whose name is of the form validateKey:error: if the receiver has implemented such a method, otherwise it simply returns YES.
  - (BOOL)validateValue: (id*)aValue forKey: (NSString*)aKey error: (out NSError**)anError;

  /// Returns the result of calling -validateValue:forKey:error: on the receiver using aPath to determine the key value in the same manner as the -valueForKeyPath: method.
  - (BOOL)validateValue: (id*)aValue forKeyPath: (NSString*)aKey error: (out NSError**)anError;

  /// Returns the value associated with the supplied key as an object. Scalar attributes are converted to corresponding objects. The search order is: Accessor methods: getKey key If the receiver's class allows +accessInstanceVariablesDirectly it continues with private accessors: _getKey _key and then instance variables: key _key Invokes -setValue:forUndefinedKey: if no accessor mechanism can be found and raises NSInvalidArgumentException if the accessor method takes any arguments or the type is unsupported (e.g. structs).
  - (id)valueForKey: (NSString*)aKey;

  /// Returns the object returned by invoking -valueForKeyPath: recursively on the object returned by invoking -valueForKey: on the receiver with the first key component supplied by the key path. The key components are delimited by '.'. If the key path doesn't contain any '.', this method simply invokes -valueForKey: .
  - (id)valueForKeyPath: (NSString*)aKey;

  /// Invoked when -valueForKey: / -storedValueForKey: are called with a key, which can't be associated with an accessor method or instance variable. Subclasses may override this method to add custom handling. NSObject raises an NSUndefinedKeyException, with a userInfo dictionary containing NSTargetObjectUserInfoKey with the receiver an NSUnknownUserInfoKey with the supplied key entries.
  - (id)valueForUndefinedKey: (NSString*)aKey;

  /// Iterates over the array sending the receiver -valueForKey: for each object in the array and inserting the result in a dictionary. All nil values returned by -valueForKey: are replaced by the NSNull instance in the dictionary.
  - (NSDictionary*)valuesForKeys: (NSArray*)keys;

@end
