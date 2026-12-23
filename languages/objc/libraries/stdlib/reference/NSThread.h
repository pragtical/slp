#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSThread`. Include `<Foundation/Foundation.h>`.
@interface NSThread : NSObject

  /// Returns an array of the call stack return addresses.
  + (NSArray*)callStackReturnAddresses;

  /// Returns an array of NSString objects representing the current stack in an implementation-defined format. May return an empty array if this feature is not available.
  + (NSArray *)callStackSymbols;

  /// Returns the NSThread object corresponding to the current thread. NB. In GNUstep the library internals use the GSCurrentThread() function as a more efficient mechanism for doing this job - so you cannot use a category to override this method and expect the library internals to use your implementation.
  + (NSThread*)currentThread;

  /// Create a new thread - use this method rather than alloc-init. The new thread will begin executing the message given by aSelector, aTarget, and anArgument. This should have no return value, and must set up an autorelease pool if retain/release memory management is used. It should free this pool before it finishes execution.
  + (void)detachNewThreadSelector: (SEL)aSelector toTarget: (id)aTarget withObject: (id)anArgument;

  /// Detaches a new thread with block as its entry point.
  + (void)detachNewThreadWithBlock: (GSThreadBlock)block;

  /// Terminates the current thread. Normally you don't need to call this method explicitly, since exiting the method with which the thread was detached causes this method to be called automatically.
  + (void)exit;

  /// Returns a boolean indicating whether this thread is the main thread of the process.
  + (BOOL)isMainThread;

  /// Returns a flag to say whether the application is multi-threaded or not. An application is considered to be multi-threaded if any thread other than the main thread has been started, irrespective of whether that thread has since terminated. NB. This method returns YES if called within a handler processing NSWillBecomeMultiThreadedNotification
  + (BOOL)isMultiThreaded;

  /// Returns the main thread of the process.
  + (NSThread*)mainThread;

  /// Set the priority of the current thread. This is a value in the range 0.0 (lowest) to 1.0 (highest) which is mapped to the underlying system priorities.
  + (BOOL)setThreadPriority: (double)pri;

  /// Suspends execution of the process for the specified period.
  + (void)sleepForTimeInterval: (NSTimeInterval)ti;

  /// Delaying a thread ... pause until the specified date.
  + (void)sleepUntilDate: (NSDate*)date;

  /// Return the priority of the current thread.
  + (double)threadPriority;

  /// Cancels the receiving thread.
  - (void)cancel;

  /// Initialize a thread without starting it. Override `main` in a subclass and use `start` to launch it.
  - (id)init;

  /// Initialises a NSThread object with block as the entry point.
  - (instancetype)initWithBlock: (GSThreadBlock)block;

  /// Initialises the receiver to send the message aSelector to the object aTarget with the argument anArgument (which may be nil). The arguments aTarget and aSelector are retained while the thread is running. The method implementation of aSelector is responsible for creating and destroying an autorelease pool if it uses (either directly or indirectly) any code with autoreleases.
  - (id)initWithTarget: (id)aTarget selector: (SEL)aSelector object: (id)anArgument;

  /// Returns a boolean indicating whether the receiving thread has been cancelled.
  - (BOOL)isCancelled;

  /// Returns a boolean indicating whether the receiving thread has been started (and has not yet finished or been cancelled).
  - (BOOL)isExecuting;

  /// Returns a boolean indicating whether the receiving thread has completed executing.
  - (BOOL)isFinished;

  /// Returns a boolean indicating whether this thread is the main thread of the process.
  - (BOOL)isMainThread;

  /// Do not call this directly. This method is called to send the message that the receiver was initialised with at the point when the thread starts executing.
  - (void)main;

  /// Removes the mutex (either as the one we are waiting for or as a held mutex. For internal use only ... do not call this method.
  - (NSString *)mutexDrop: (id)mutex;

  /// Converts a waiting mutex to a held one (if mutex is nil), or increments the recursion count of a mutex already held by this thread. For internal use only ... do not call this method.
  - (NSString *)mutexHold: (id)mutex;

  /// Register the mutex that the thread is waiting for. For internal use only ... do not call this method.
  - (NSString *)mutexWait: (id)mutex;

  /// Returns the name of the receiver.
  - (NSString*)name;

  /// Sets the name of the receiver.
  - (void)setName: (NSString*)aName;

  /// Sets the size of the receiver's stack.
  - (void)setStackSize: (NSUInteger)stackSize;

  /// Returns the size of the receiver's stack.
  - (NSUInteger)stackSize;

  /// Starts the receiver executing.
  - (void)start;

  /// Return the thread dictionary. This dictionary can be used to store arbitrary thread specific data. NB. This cannot be autoreleased, since we cannot be sure that the autorelease pool for the thread will continue to exist for the entire life of the thread!
  - (NSMutableDictionary*)threadDictionary;

@end
