#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSOperationQueue`. Include `<Foundation/Foundation.h>`.
@interface NSOperationQueue : NSObject

  /// If called from within the -main method of an operation which is currently being executed by a queue, this returns the queue instance in use.
  + (id)currentQueue;

  /// Returns the default queue on the main thread.
  + (id)mainQueue;

  /// Adds an operation to the receiver.
  - (void)addOperation: (NSOperation *)op;

  /// This method wraps a block in an operation and adds it to the queue.
  - (void)addOperationWithBlock: (GSBlockOperationBlock)block;

  /// This method wraps an invocation in an operation and adds it to the queue.
  - (void)addOperationWithInvocation: (NSInvocation*)inv;

  /// Adds multiple operations to the receiver and (optionally) waits for all the operations in the queue to finish.
  - (void)addOperations: (NSArray *)ops waitUntilFinished: (BOOL)shouldWait;

  /// Cancels all outstanding operations in the queue.
  - (void)cancelAllOperations;

  /// Returns a flag indicating whether the queue is currently suspended.
  - (BOOL)isSuspended;

  /// Returns the value set using the -setMaxConcurrentOperationCount: method, or NSOperationQueueDefaultMaxConcurrentOperationCount if none has been set.
  - (NSInteger)maxConcurrentOperationCount;

  /// Return the name of this operation queue.
  - (NSString*)name;

  /// Return the number of operations in the queue at an instant.
  - (NSUInteger)operationCount;

  /// Returns all the operations in the queue at an instant.
  - (NSArray *)operations;

  /// Sets the number of concurrent operations permitted. The default (NSOperationQueueDefaultMaxConcurrentOperationCount) means that the queue should decide how many it does based on system load etc.
  - (void)setMaxConcurrentOperationCount: (NSInteger)cnt;

  /// Sets the name for this operation queue.
  - (void)setName: (NSString*)s;

  /// Marks the receiver as suspended ... while suspended an operation queue will not start any more operations.
  - (void)setSuspended: (BOOL)flag;

  /// Sets the underlying dispatch queue. Throws `NSInvalidArgumentException` if: - The argument is `NULL` - There are operations in the queue `(operationCount > 0)` - The argument is the value returned by `dispatch_get_main_queue()`
  - (void)setUnderlyingQueue: (dispatch_queue_t)dispatchQueue;

  /// Returns the underlying dispatch queue.
  - (dispatch_queue_t)underlyingQueue;

  /// Waits until all operations in the queue have finished (or been cancelled and removed from the queue).
  - (void)waitUntilAllOperationsAreFinished;

@end
