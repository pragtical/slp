#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitSpeed`. Include `<Foundation/Foundation.h>`.
@interface NSUnitSpeed : NSDimension

  /// The kilometers per hour measurement of speed.
  + (NSUnitSpeed*)kilometersPerHour;

  /// The knots measurement of speed.
  + (NSUnitSpeed*)knots;

  /// The meters per second measurement of speed.
  + (NSUnitSpeed*)metersPerSecond;

  /// The miles per hour measurement of speed.
  + (NSUnitSpeed*)milesPerHour;

@end
