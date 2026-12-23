#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSCondition`. Include `<Foundation/Foundation.h>`.
@interface NSCondition : NSObject

  /// Wakes all threads that are waiting on this condition.
  - (void)broadcast;

  /// Returns the name used for debugging messages.
  - (NSString*)name;

  /// Sets the name used for debugging messages.
  - (void)setName: (NSString*)newName;

  /// Wakes wany one of the threads that are waiting on this condition.
  - (void)signal;

  /// Blocks and atomically unlocks the receiver. This method should only be called when the receiver is locked. The caller will then block until the receiver is sent either a -signal or -broadcast message from another thread. At which point, the calling thread will reacquire the lock.
  - (void)wait;

  /// Blocks the calling thread and acquires the lock, in the same way as -wait. Returns YES if the condition is signaled, or NO if the timeout is reached.
  - (BOOL)waitUntilDate: (NSDate*)limit;

@end
