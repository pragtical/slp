#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitFuelEfficiency`. Include `<Foundation/Foundation.h>`.
@interface NSUnitFuelEfficiency : NSDimension

  /// The units of fuel efficiency in liters per 100 kilometers.
  + (NSUnitFuelEfficiency*)litersPer100Kilometers;

  /// The units of fuel efficiency in miles per gallon.
  + (NSUnitFuelEfficiency*)milesPerGallon;

  /// The units of fuel efficiency in miles per imperial gallon.
  + (NSUnitFuelEfficiency*)milesPerImperialGallon;

@end
