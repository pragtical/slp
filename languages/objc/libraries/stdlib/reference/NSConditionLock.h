#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSConditionLock`. Include `<Foundation/Foundation.h>`.
@interface NSConditionLock : NSObject

  /// Return the current condition of the lock.
  - (NSInteger)condition;

  /// Initialize lock with given condition.
  - (id)initWithCondition: (NSInteger)value;

  /// Report whether this lock is held by the current thread. Raises an exception if this is not supported by the system lock mechanism.
  - (BOOL)isLockedByCurrentThread;

  /// Block until acquiring lock.
  - (void)lock;

  /// Try to acquire lock and return before limit, YES if succeeded, NO if not.
  - (BOOL)lockBeforeDate: (NSDate*)limit;

  /// Acquire lock when it is available and the internal condition is equal to value. Blocks until this occurs.
  - (void)lockWhenCondition: (NSInteger)value;

  /// Try to acquire lock, when internal condition is equal to condition_to_meet, and return before limit, YES if succeeded, NO if not.
  - (BOOL)lockWhenCondition: (NSInteger)condition_to_meet beforeDate: (NSDate*)limitDate;

  /// Return the name of the receiver or nil of none has been set.
  - (NSString*)name;

  /// Sets the name of the receiver (for use in debugging).
  - (void)setName: (NSString*)name;

  /// Try to acquire lock regardless of condition and return immediately, YES if succeeded, NO if not.
  - (BOOL)tryLock;

  /// Try to acquire lock if condition is equal to value and return immediately in any case, YES if succeeded, NO if not.
  - (BOOL)tryLockWhenCondition: (NSInteger)value;

  /// Relinquish lock.
  - (void)unlock;

  /// Relinquish the lock, setting internal condition to value.
  - (void)unlockWithCondition: (NSInteger)value;

@end
