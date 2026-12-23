#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitEnergy`. Include `<Foundation/Foundation.h>`.
@interface NSUnitEnergy : NSDimension

  /// The units of energy in calories.
  + (NSUnitEnergy*)calories;

  /// The units of energy in joules.
  + (NSUnitEnergy*)joules;

  /// The units of energy in kilocalories.
  + (NSUnitEnergy*)kilocalories;

  /// The units of energy in kilojoules.
  + (NSUnitEnergy*)kilojoules;

  /// The units of energy in kilawatt hours.
  + (NSUnitEnergy*)kilowattHours;

@end
