#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitConverter`. Include `<Foundation/Foundation.h>`.
@interface NSUnitConverter : NSObject

  /// For a given unit, returns the specified value of that unit based on the units dimension.
  - (double)baseUnitValueFromValue: (double)value;

  /// For a unit, returns the specified value of the base unit in terms of that unit.
  - (double)valueFromBaseUnitValue: (double)baseUnitValue;

@end
