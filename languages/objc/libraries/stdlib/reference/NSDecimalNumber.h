#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDecimalNumber`. Include `<Foundation/Foundation.h>`.
@interface NSDecimalNumber : NSNumber

  /// New instance with given value. Note an NSDecimal may be created using the function NSDecimalFromString().
  + (NSDecimalNumber*)decimalNumberWithDecimal: (NSDecimal)decimal;

  /// New instance by component. Note that the precision of this initializer is limited.
  + (NSDecimalNumber*)decimalNumberWithMantissa: (unsigned long long)mantissa exponent: (short)exponent isNegative: (BOOL)isNegative;

  /// New instance from string. Arbitrary precision is preserved, though calling one of the decimalNumberBy... methods will return a result constrained by the current scale . Number format is parsed according to current default locale.
  + (NSDecimalNumber*)decimalNumberWithString: (NSString *)numericString;

  /// New instance from string. Arbitrary precision is preserved, though calling one of the decimalNumberBy... methods will return a result constrained by the current scale . Number format is parsed according to given locale.
  + (NSDecimalNumber*)decimalNumberWithString: (NSString *)numericString locale: (id _Nullable)locale;

  /// Returns the default rounding/precision/exception handling behavior, which is same as [NSDecimalNumberHandler+defaultDecimalNumberHandler] unless it has been explicitly set otherwise.
  + (id <NSDecimalNumberBehaviors>)defaultBehavior;

  /// Return maximum positive value that can be represented.
  + (NSDecimalNumber*)maximumDecimalNumber;

  /// Return minimum negative value ( not the smallest positive value) that can be represented.
  + (NSDecimalNumber*)minimumDecimalNumber;

  /// Return a fixed value representing an NaN.
  + (NSDecimalNumber*)notANumber;

  /// Return a constant object with a value of one.
  + (NSDecimalNumber*)one;

  /// Sets the default rounding/precision/exception handling behavior to the given behavior. If this is not called, behavior defaults to [NSDecimalNumberHandler+defaultDecimalNumberHandler].
  + (void)setDefaultBehavior: (id <NSDecimalNumberBehaviors>)behavior;

  /// Return a constant object with a value of zero.
  + (NSDecimalNumber*)zero;

  /// Compares with other number, returning less, greater, or equal.
  - (NSComparisonResult)compare: (NSNumber *)decimalNumber;

  /// Adds self to decimalNumber and returns new result, using +defaultBehavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByAdding: (NSDecimalNumber*)decimalNumber;

  /// Adds self to decimalNumber and returns new result, using given behavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByAdding: (NSDecimalNumber*)decimalNumber withBehavior: (id<NSDecimalNumberBehaviors>)behavior;

  /// Divides self by decimalNumber and returns new result, using +defaultBehavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByDividingBy: (NSDecimalNumber*)decimalNumber;

  /// Divides self by decimalNumber and returns new result, using given behavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByDividingBy: (NSDecimalNumber*)decimalNumber withBehavior: (id <NSDecimalNumberBehaviors>)behavior;

  /// Multiplies self by decimalNumber and returns new result, using +defaultBehavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByMultiplyingBy: (NSDecimalNumber*)decimalNumber;

  /// Multiplies self by decimalNumber and returns new result, using given behavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByMultiplyingBy: (NSDecimalNumber*)decimalNumber withBehavior: (id <NSDecimalNumberBehaviors>)behavior;

  /// Multiplies self by given power of 10 and returns new result, using +defaultBehavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByMultiplyingByPowerOf10: (short)power;

  /// Multiplies self by given power of 10 and returns new result, using given behavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByMultiplyingByPowerOf10: (short)power withBehavior: (id <NSDecimalNumberBehaviors>)behavior;

  /// Raises self to given positive integer power and returns new result, using +defaultBehavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByRaisingToPower: (NSUInteger)power;

  /// Raises self to given positive integer power and returns new result, using given behavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberByRaisingToPower: (NSUInteger)power withBehavior: (id <NSDecimalNumberBehaviors>)behavior;

  /// Returns rounded version of underlying decimal.
  - (NSDecimalNumber*)decimalNumberByRoundingAccordingToBehavior: (id <NSDecimalNumberBehaviors>)behavior;

  /// Subtracts decimalNumber from self and returns new result, using +defaultBehavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberBySubtracting: (NSDecimalNumber*) decimalNumber;

  /// Subtracts decimalNumber from self and returns new result, using given behavior for rounding/precision/error handling.
  - (NSDecimalNumber*)decimalNumberBySubtracting: (NSDecimalNumber*) decimalNumber withBehavior: (id <NSDecimalNumberBehaviors>)behavior;

  /// Return underlying value as an NSDecimal structure.
  - (NSDecimal)decimalValue;

  /// Returns string version of number formatted according to locale.
  - (NSString*)descriptionWithLocale: (id _Nullable)locale;

  /// Returns underlying value as a double , which may be an approximation if precision greater than the default of 38.
  - (double)doubleValue;

  /// Initialize with given value. Note an NSDecimal may be created using the function NSDecimalFromString().
  - (id)initWithDecimal: (NSDecimal)decimal;

  /// Initialize by component. Note that the precision of this initializer is limited.
  - (id)initWithMantissa: (unsigned long long)mantissa exponent: (short)exponent isNegative: (BOOL)flag;

  /// Initialize from string. Arbitrary precision is preserved, though calling one of the decimalNumberBy... methods will return a result constrained by the current scale . Number format is parsed according to current default locale.
  - (id)initWithString: (NSString *)numberValue;

  /// Initialize from string. Arbitrary precision is preserved, though calling one of the decimalNumberBy... methods will return a result constrained by the current scale . Number format is parsed according to given locale.
  - (id)initWithString: (NSString *)numberValue locale: (id _Nullable)locale;

  /// Returns the Objective-C type ( @encode(...) compatible) of the data contained NSDecimalNumber , which is by convention "d" (for double), even though this is not strictly accurate.
  - (const char *)objCType;

@end
