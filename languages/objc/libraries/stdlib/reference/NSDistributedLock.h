#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDistributedLock`. Include `<Foundation/Foundation.h>`.
@interface NSDistributedLock : NSObject

  /// Return a distributed lock for aPath. See -initWithPath: for details.
  + (NSDistributedLock*)lockWithPath: (NSString*)aPath;

  /// Forces release of the lock whether the receiver owns it or not. Raises an NSGenericException if unable to remove the lock.
  - (void)breakLock;

  /// Initialises the receiver with the specified filesystem path. The location in the filesystem must be accessible for this to be usable. That is, the processes using the lock must be able to access, create, and destroy files at the path. The directory in which the last path component resides must already exist ... create it using NSFileManager if you need to.
  - (id)initWithPath: (NSString*)aPath;

  /// Returns the date at which the lock was acquired by any NSDistributedLock using the same path. If nothing has the lock, this returns nil.
  - (NSDate*)lockDate;

  /// Attempt to acquire the lock and return YES on success, NO on failure. May raise an NSGenericException if a problem occurs.
  - (BOOL)tryLock;

  /// Releases the lock. Raises an NSGenericException if unable to release the lock (for instance if the receiver does not own it or another process has broken it).
  - (void)unlock;

@end
