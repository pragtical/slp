#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSGarbageCollector`. Include `<Foundation/Foundation.h>`.
@interface NSGarbageCollector : NSObject

  /// Obsolete ... returns nil because garbage collection no longer exists.
  + (id)defaultCollector;

  /// Obsolete ... does nothing because garbage collection no longer exists.
  - (void)collectExhaustively;

  /// Obsolete ... does nothing because garbage collection no longer exists.
  - (void)collectIfNeeded;

  /// Obsolete ... does nothing because garbage collection no longer exists.
  - (void)disable;

  /// Obsolete ... does nothing because garbage collection no longer exists.
  - (void)disableCollectorForPointer: (void *)ptr;

  /// Obsolete ... does nothing because garbage collection no longer exists.
  - (void)enable;

  /// Obsolete ... does nothing because garbage collection no longer exists.
  - (void)enableCollectorForPointer: (void *)ptr;

  /// Obsolete ... returns NO because garbage collection no longer exists.
  - (BOOL)isCollecting;

  /// Obsolete ... returns NO because garbage collection no longer exists.
  - (BOOL)isEnabled;

  /// Returns the default zone.
  - (NSZone*)zone;

@end
