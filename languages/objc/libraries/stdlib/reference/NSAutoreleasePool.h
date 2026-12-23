#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSAutoreleasePool`. Include `<Foundation/Foundation.h>`.
@interface NSAutoreleasePool : NSObject

  /// Adds anObj to the current autorelease pool. If there is no autorelease pool in the thread, a warning is logged and the object is leaked (ie it will not be released).
  + (void)addObject: (id)anObj;

  /// Allocate and return an autorelease pool instance. If there is an already-allocated NSAutoreleasePool available, save time by just returning that, rather than allocating a new one. The pool instance becomes the current autorelease pool for this thread.
  + (id)allocWithZone: (NSZone*)zone;

  /// Counts the number of times that the specified object occurs in autorelease pools in the current thread. This method is slow and should probably only be used for debugging purposes.
  + (unsigned)autoreleaseCountForObject: (id)anObject;

  /// Return the currently active autorelease pool.
  + (id)currentPool;

  /// Specifies whether objects contained in autorelease pools are to be released when the pools are deallocated (by default YES). You can set this to NO for debugging purposes.
  + (void)enableRelease: (BOOL)enable;

  /// When autorelease pools are deallocated, the memory they used is retained in a cache for re-use so that new polls can be created very quickly. This method may be used to empty that cache, ensuring that the minimum memory is used by the application.
  + (void)freeCache;

  /// Specifies a limit to the number of objects that may be added to an autorelease pool. When this limit is reached an exception is raised. You can set this to a smallish value to catch problems with code that autoreleases too many objects to operate efficiently. Default value is maxint.
  + (void)setPoolCountThreshold: (unsigned)c;

  /// Adds anObj to this autorelease pool.
  - (void)addObject: (id)anObj;

  /// Raises an exception - pools should not be autoreleased.
  - (id)autorelease;

  /// Return the number of objects in this pool.
  - (unsigned)autoreleaseCount;

  /// Intended to trigger a garbage collection run (if needed) when called in a garbage collected environment. In a non-garbage collected environment, this method implements the undocumented MacOS-X behavior, and releases the receiver.
  - (void)drain;

  /// Empties the current pool by releasing all the autoreleased objects in it. Also destroys any child pools (ones created after the receiver in the same thread) causing any objects in those pools to be released. This is a low cost (efficient) method which may be used to get rid of autoreleased objects in the pool, but carry on using the pool.
  - (void)emptyPool;

  /// Destroys the receiver (calls -dealloc).
  - (oneway void)release;

  /// Raises an exception ... pools should not be retained.
  - (id)retain;

@end
