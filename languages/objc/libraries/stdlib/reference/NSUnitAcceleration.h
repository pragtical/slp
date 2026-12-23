#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitAcceleration`. Include `<Foundation/Foundation.h>`.
@interface NSUnitAcceleration : NSDimension

  /// Units of accelleration equal to the gravitational constant.
  + (NSUnitAcceleration*)gravity;

  /// Units of accelleration in meters per second squared.
  + (NSUnitAcceleration*)metersPerSecondSquared;

@end
