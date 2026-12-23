#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitDuration`. Include `<Foundation/Foundation.h>`.
@interface NSUnitDuration : NSDimension

  /// Units of duration in hours.
  + (NSUnitDuration*)hours;

  /// Units of duration in minutes.
  + (NSUnitDuration*)minutes;

  /// Units of duration in seconds.
  + (NSUnitDuration*)seconds;

@end
