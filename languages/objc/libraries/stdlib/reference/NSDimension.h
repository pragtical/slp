#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDimension`. Include `<Foundation/Foundation.h>`.
@interface NSDimension : NSUnit

  /// Return a base unit.
  + (instancetype)baseUnit;

  /// The NSUnitConverter instance used for this NSDimension object.
  - (NSUnitConverter*)converter;

  /// Initialize with symbol and an NSUnitConverter.
  - (instancetype)initWithSymbol: (NSString*)symbol converter: (NSUnitConverter*)converter;

@end
