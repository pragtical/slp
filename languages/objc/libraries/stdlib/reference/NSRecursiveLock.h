#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSRecursiveLock`. Include `<Foundation/Foundation.h>`.
@interface NSRecursiveLock : NSObject

  /// Report whether this lock is held by the current thread. Raises an exception if this is not supported by the system lock mechanism.
  - (BOOL)isLockedByCurrentThread;

  /// Block until acquiring lock.
  - (void)lock;

  /// Try to acquire lock and return before limit, YES if succeeded, NO if not.
  - (BOOL)lockBeforeDate: (NSDate*)limit;

  /// Return the name of the receiver or nil of none has been set.
  - (NSString*)name;

  /// Sets the name of the receiver (for use in debugging).
  - (void)setName: (NSString*)name;

  /// Try to acquire lock regardless of condition and return immediately, YES if succeeded, NO if not.
  - (BOOL)tryLock;

  /// Relinquish lock.
  - (void)unlock;

@end
