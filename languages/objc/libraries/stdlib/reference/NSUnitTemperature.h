#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitTemperature`. Include `<Foundation/Foundation.h>`.
@interface NSUnitTemperature : NSDimension

  /// The kelvin unit of celsius.
  + (NSUnitTemperature*)celsius;

  /// The kelvin unit of fahenheit.
  + (NSUnitTemperature*)fahrenheit;

  /// The kelvin unit of temperature.
  + (NSUnitTemperature*)kelvin;

@end
