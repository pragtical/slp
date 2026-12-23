#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitPressure`. Include `<Foundation/Foundation.h>`.
@interface NSUnitPressure : NSDimension

  /// The bars unit of pressure.
  + (NSUnitPressure*)bars;

  /// The gigapascals unit of pressure.
  + (NSUnitPressure*)gigapascals;

  /// The hetcopascals unit of pressure.
  + (NSUnitPressure*)hectopascals;

  /// The inches of mercury unit of pressure.
  + (NSUnitPressure*)inchesOfMercury;

  /// The kilopascals unit of pressure.
  + (NSUnitPressure*)kilopascals;

  /// The megapascals unit of pressure.
  + (NSUnitPressure*)megapascals;

  /// The millibars unit of pressure.
  + (NSUnitPressure*)millibars;

  /// The millimeters of mercury of pressure.
  + (NSUnitPressure*)millimetersOfMercury;

  /// The newtons per meters squared unit of pressure.
  + (NSUnitPressure*)newtonsPerMetersSquared;

  /// The pounds of per square inch of pressure.
  + (NSUnitPressure*)poundsForcePerSquareInch;

@end
