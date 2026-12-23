#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSNumber`. Include `<Foundation/Foundation.h>`.
@interface NSNumber : NSValue

  /// New instance from boolean value.
  + (NSNumber*)numberWithBool: (BOOL)value;

  /// New instance from signed char value.
  + (NSNumber*)numberWithChar: (signed char)value;

  /// New instance from double value.
  + (NSNumber*)numberWithDouble: (double)value;

  /// New instance from float value.
  + (NSNumber*)numberWithFloat: (float)value;

  /// New instance from (signed) int value.
  + (NSNumber*)numberWithInt: (signed int)value;

  /// Return a number intialised with NSInteger.
  + (NSNumber*)numberWithInteger: (NSInteger)value;

  /// New instance from (signed) long value.
  + (NSNumber*)numberWithLong: (signed long)value;

  /// New instance from (signed) long long value.
  + (NSNumber*)numberWithLongLong: (signed long long)value;

  /// New instance from (signed) short value.
  + (NSNumber*)numberWithShort: (signed short)value;

  /// New instance from unsigned char value.
  + (NSNumber*)numberWithUnsignedChar: (unsigned char)value;

  /// New instance from unsigned int value.
  + (NSNumber*)numberWithUnsignedInt: (unsigned int)value;

  /// Return a number intialised with NSUInteger.
  + (NSNumber*)numberWithUnsignedInteger: (NSUInteger)value;

  /// New instance from unsigned long value.
  + (NSNumber*)numberWithUnsignedLong: (unsigned long)value;

  /// New instance from unsigned long long value.
  + (NSNumber*)numberWithUnsignedLongLong: (unsigned long long)value;

  /// New instance from unsigned short value.
  + (NSNumber*)numberWithUnsignedShort: (unsigned short)value;

  /// Return value as a BOOL; this will in fact be a char value converted if necessary from type initialized with; if you wish to consider anything nonzero TRUE do not compare directly to YES, but use '!= NO' .
  - (BOOL)boolValue;

  /// Returns value as a signed char, converting if necessary.
  - (signed char)charValue;

  /// Compares receiver with otherNumber, using C type conversion if necessary, and returns NSOrderedAscending , NSOrderedDescending , or NSOrderedSame depending on whether it is less than, greater than, or equal to otherNumber.
  - (NSComparisonResult)compare: (NSNumber*)otherNumber;

  /// Obtaining an NSDecimalNumber version of an ordinary NSNumber.
  - (NSDecimal)decimalValue;

  /// Returns the string representation of this number using a non-localised conversion (decimal point is '.' irrespective of the locale).
  - (NSString*)description;

  /// Produces a string representation of the number. For a boolean this will be either 'true' or 'false'. For other numbers the format is produced using the initWithFormat:locale:... method of NSString, and the format depends on the type of number as follows - char %i short %hi int %i long %li long long %lli unsigned char %u unsigned short %hu unsigned int %u unsigned long %lu unsigned long long %llu float %0.7g double %0.16g
  - (NSString*)descriptionWithLocale: (id _Nullable)locale;

  /// Returns value as a double, converting if necessary.
  - (double)doubleValue;

  /// Returns value as a float, converting if necessary.
  - (float)floatValue;

  /// Initialize from boolean value.
  - (id)initWithBool: (BOOL)value;

  /// Initialize from signed char value.
  - (id)initWithChar: (signed char)value;

  /// Initialize from double value.
  - (id)initWithDouble: (double)value;

  /// Initialize from float value.
  - (id)initWithFloat: (float)value;

  /// Initialize from (signed) int value.
  - (id)initWithInt: (signed int)value;

  /// Initialise the receiver with NSInteger content.
  - (id)initWithInteger: (NSInteger)value;

  /// Initialize from (signed) long value.
  - (id)initWithLong: (signed long)value;

  /// Initialize from (signed) long long value.
  - (id)initWithLongLong: (signed long long)value;

  /// Initialize from (signed) short value.
  - (id)initWithShort: (signed short)value;

  /// Initialize from unsigned char value.
  - (id)initWithUnsignedChar: (unsigned char)value;

  /// Initialize from unsigned int value.
  - (id)initWithUnsignedInt: (unsigned int)value;

  /// Initialise the receiver with NSUInteger content.
  - (id)initWithUnsignedInteger: (NSUInteger)value;

  /// Initialize from unsigned long value.
  - (id)initWithUnsignedLong: (unsigned long)value;

  /// Initialize from unsigned long long value.
  - (id)initWithUnsignedLongLong: (unsigned long long)value;

  /// Initialize from unsigned short value.
  - (id)initWithUnsignedShort: (unsigned short)value;

  /// Returns value as a (signed) int, converting if necessary.
  - (signed int)intValue;

  /// Return the contents of the receiver as NSInteger.
  - (NSInteger)integerValue;

  /// Returns whether receiver and otherNumber represent the same numerical value.
  - (BOOL)isEqualToNumber: (NSNumber*)otherNumber;

  /// Returns value as a (signed) long long, converting if necessary.
  - (signed long long)longLongValue;

  /// Returns value as a (signed) long, converting if necessary.
  - (signed long)longValue;

  /// Returns value as a (signed) short, converting if necessary.
  - (signed short)shortValue;

  /// Returns -description .
  - (NSString*)stringValue;

  /// Returns value as an unsigned char, converting if necessary.
  - (unsigned char)unsignedCharValue;

  /// Returns value as an unsigned int, converting if necessary.
  - (unsigned int)unsignedIntValue;

  /// Return the contents of the receiver as NSUInteger.
  - (NSUInteger)unsignedIntegerValue;

  /// Returns value as an unsigned long long, converting if necessary.
  - (unsigned long long)unsignedLongLongValue;

  /// Returns value as an unsigned long, converting if necessary.
  - (unsigned long)unsignedLongValue;

  /// Returns value as an unsigned short, converting if necessary.
  - (unsigned short)unsignedShortValue;

@end
