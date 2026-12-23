#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSOperation`. Include `<Foundation/Foundation.h>`.
@interface NSOperation : NSObject

  /// Calls +operationTarget:performSelector:withObject: passing a nil object.
  + (GSOperation*)operationTarget: (id)aTarget performSelector: (SEL)aSelector;

  /// Creates and returns an autoreleased GSOperation instance set up with one item to make a target object perform a selector.
  + (GSOperation*)operationTarget: (id)aTarget performSelector: (SEL)aSelector withObject: (id)anObject;

  /// Adds a dependency to the receiver. The receiver is not considered ready to execute until all of its dependencies have finished executing. You must not add a particular object to the receiver more than once. You must not create loops of dependencies (this would cause deadlock).
  - (void)addDependency: (NSOperation *)op;

  /// Marks the operation as cancelled (causes subsequent calls to the -isCancelled method to return YES). This does not directly cause the receiver to stop executing ... it is the responsibility of the receiver to call -isCancelled while executing and act accordingly. If an operation in a queue is cancelled before it starts executing, it will be removed from the queue (though not necessarily immediately). Calling this method on an object which has already finished executing has no effect.
  - (void)cancel;

  /// Returns the block that will be executed after the operation finishes.
  - (GSOperationCompletionBlock)completionBlock;

  /// Returns the delegate (if any) set to handle completion of the operation. Use this rather than -completionBlock (do not attempt to use both).
  - (id<GSOperationCompletion>)delegate;

  /// Returns all the dependencies of the receiver in the order in which they were added.
  - (NSArray *)dependencies;

  /// This method should return YES if the -cancel method has been called. NB. a cancelled operation may still be executing.
  - (BOOL)isCancelled;

  /// This method returns YES if the receiver handles its own environment or threading rather than expecting to run in an evironment set up elsewhere (eg, by an [NSOperationQueue] instance). The default implementation returns NO.
  - (BOOL)isConcurrent;

  /// This method should return YES if the receiver is currently executing its -main method (even if -cancel has been called).
  - (BOOL)isExecuting;

  /// This method should return YES if the receiver has finished executing its -main method (irrespective of whether the execution completed due to cancellation, failure, or success).
  - (BOOL)isFinished;

  /// This method should return YES when the receiver is ready to begin executing. That is, the receiver must have no dependencies which have not finished executing. Also returns YES if the operation has been cancelled (even if there are unfinished dependencies). An executing or finished operation is also considered to be ready.
  - (BOOL)isReady;

  /// This is the method which actually performs the operation ... the default implementation does nothing. You MUST ensure that your implemention of -main does not raise any exception or call [NSThread+exit] as either of these will terminate the operation prematurely resulting in the operation never reaching the -isFinished state. If you are writing a concurrent subclass, you should override -start instead of (or as well as) the -main method.
  - (void)main;

  /// Returns the priority set using the -setQueuePriority: method, or NSOperationQueuePriorityNormal if no priority has been set.
  - (NSOperationQueuePriority)queuePriority;

  /// Removes a dependency from the receiver.
  - (void)removeDependency: (NSOperation *)op;

  /// Sets the block that will be executed when the operation has finished.
  - (void)setCompletionBlock: (GSOperationCompletionBlock)aBlock;

  /// Sets the delegate that will be messaged when the operation has finished. The operation uses a weak reference to the delegate, it does not retain it. Use this rather than -setCompletionBlock: (do not attempt to use both).
  - (void)setDelegate: (id<GSOperationCompletion>)anObject;

  /// Sets the priority for the receiver. If the value supplied is not one of the predefined queue priorities, it is converted into the next available defined value moving towards NSOperationQueuePriorityNormal.
  - (void)setQueuePriority: (NSOperationQueuePriority)priority;

  /// Sets the thread priority to be used while executing then -main method. The priority change is implemented in the -start method, so if you are replacing -start you are responsible for managing this. The valid range is 0.0 to 1.0
  - (void)setThreadPriority: (double)prio;

  /// This method is called to start execution of the receiver. For concurrent operations, the subclass must override this method to set up the environment for the operation to execute, must execute the -main method, must ensure that -isExecuting and -isFinished return the correct values, and must manually call key-value-observing methods to notify observers of the state of those two properties. The subclass implementation must NOT call the superclass implementation. For non-concurrent operations, the default implementation of this method performs all the work of setting up environment etc, and the subclass only needs to override the -main method.
  - (void)start;

  /// Returns the thread priority to be used executing the -main method. The default is 0.5
  - (double)threadPriority;

  /// This method blocks the current thread until the receiver finishes. Care must be taken to avoid deadlock ... you must not call this method from the same thread that the receiver started in.
  - (void)waitUntilFinished;

@end
