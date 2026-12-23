#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitAngle`. Include `<Foundation/Foundation.h>`.
@interface NSUnitAngle : NSDimension

  /// Units of angle in arc minutes.
  + (NSUnitAngle*)arcMinutes;

  /// Units of angle arc seconds.
  + (NSUnitAngle*)arcSeconds;

  /// Units of angle in degrees.
  + (NSUnitAngle*)degrees;

  /// Units of area in square megameters.
  + (NSUnitAngle*)gradians;

  /// Units of angle in radians.
  + (NSUnitAngle*)radians;

  /// Units of area in square megameters.
  + (NSUnitAngle*)revolutions;

@end
