#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitFrequency`. Include `<Foundation/Foundation.h>`.
@interface NSUnitFrequency : NSDimension

  /// The units of frequency in gigahertz.
  + (NSUnitFrequency*)gigahertz;

  /// The units of frequency in hertz.
  + (NSUnitFrequency*)hertz;

  /// The units of frequency in kilohertz.
  + (NSUnitFrequency*)kilohertz;

  /// The units of frequency in megahertz.
  + (NSUnitFrequency*)megahertz;

  /// The units of frequency in microhertz.
  + (NSUnitFrequency*)microhertz;

  /// The units of frequency in millihertz.
  + (NSUnitFrequency*)millihertz;

  /// The units of frequency in nanohertz.
  + (NSUnitFrequency*)nanohertz;

  /// The units of frequency in terahertz.
  + (NSUnitFrequency*)terahertz;

@end
