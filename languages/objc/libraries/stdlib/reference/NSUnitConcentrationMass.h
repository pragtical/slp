#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitConcentrationMass`. Include `<Foundation/Foundation.h>`.
@interface NSUnitConcentrationMass : NSDimension

  /// Concentration units in grams per liter.
  + (NSUnitConcentrationMass*)gramsPerLiter;

  /// Concentration units in milligrams per deciliter.
  + (NSUnitConcentrationMass*)milligramsPerDeciliter;

  /// Concentration units in grams per mole.
  + (NSUnitConcentrationMass*)millimolesPerLiterWithGramsPerMole: (double)gramsPerMole;

@end
