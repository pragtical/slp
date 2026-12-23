#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitConverterLinear`. Include `<Foundation/Foundation.h>`.
@interface NSUnitConverterLinear : NSUnitConverter

  /// Return the coefficient.
  - (double)coefficient;

  /// Return the constant.
  - (double)constant;

  /// Initialize with the coefficient.
  - (instancetype)initWithCoefficient: (double)coefficient;

  /// Initialize with the coefficient and constant.
  - (instancetype)initWithCoefficient: (double)coefficient constant: (double)constant;

@end
