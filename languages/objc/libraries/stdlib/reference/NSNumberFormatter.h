#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSNumberFormatter`. Include `<Foundation/Foundation.h>`.
@interface NSNumberFormatter : NSFormatter

  /// Returns the formatter behavior previously set as the default using the +setDefaultFormatterBehavior: method.
  + (NSNumberFormatterBehavior)defaultFormatterBehavior;

  /// Sets the default behavior of number formatters. NB. If GNUstep has been built without the ICU library, NSNumberFormatterBehavior10_0 is currently used irrespective of this setting.
  + (void)setDefaultFormatterBehavior: (NSNumberFormatterBehavior) behavior;

  /// Returns whether number parsing will accept floating point values or generate an exception (only int values are valid). Default is YES.
  - (BOOL)allowsFloats;

  /// Returns the exact attributed string used for nil values. By default this is an empty string.
  - (NSAttributedString*)attributedStringForNil;

  /// Returns the exact attributed string used for NaN values. By default this is the string "NaN" with no attributes.
  - (NSAttributedString*)attributedStringForNotANumber;

  /// Returns the exact attributed string used for zero values. By default this is based on the format for zero values, if set, or the format for positive values otherwise.
  - (NSAttributedString*)attributedStringForZero;

  /// Returns thousands separator used; default is '.'.
  - (NSString*)decimalSeparator;

  /// Returns the format string this instance was initialized with.
  - (NSString*)format;

  /// Returns the behavior of the receiver, either the default behavior set for number formatters, or the behavior specified by an earlier call to the -setFormatterBehavior: method.
  - (NSNumberFormatterBehavior)formatterBehavior;

  /// Returns whether thousands separator should be used, regardless of whether it is set in format. (Default is YES if explicitly set in format.)
  - (BOOL)hasThousandSeparators;

  /// Returns whether this format should defer to the locale in determining thousands separator and decimal point. The default is to NOT localize.
  - (BOOL)localizesFormat;

  /// Returns maximum value that will be accepted as valid in number parsing. Default is none.
  - (NSNumber*)maximum;

  /// Returns minimum value that will be accepted as valid in number parsing. Default is none.
  - (NSNumber*)minimum;

  /// Returns format used for negative numbers.
  - (NSString*)negativeFormat;

  /// Returns the number for this string.
  - (NSNumber *)numberFromString: (NSString *) string;

  /// Returns format used for positive numbers.
  - (NSString*)positiveFormat;

  /// Returns object specifying the rounding behavior used when truncating decimal digits in formats. Default is [NSDecimalNumberHandler+defaultDecimalNumberHandler].
  - (NSDecimalNumberHandler*)roundingBehavior;

  /// Sets whether number parsing will accept floating point values or generate an exception (only int values are valid). Default is YES.
  - (void)setAllowsFloats: (BOOL)flag;

  /// Sets the exact attributed string used for nil values. By default this is an empty string.
  - (void)setAttributedStringForNil: (NSAttributedString*)newAttributedString;

  /// Sets the exact attributed string used for NaN values. By default this is the string "NaN" with no attributes.
  - (void)setAttributedStringForNotANumber: (NSAttributedString*)newAttributedString;

  /// Sets the exact attributed string used for zero values. By default this is based on the format for zero values, if set, or the format for positive values otherwise.
  - (void)setAttributedStringForZero: (NSAttributedString*)newAttributedString;

  /// Sets thousands separator used; default is '.'.
  - (void)setDecimalSeparator: (NSString*)newSeparator;

  /// Sets format string. See class description for more information.
  - (void)setFormat: (NSString*)aFormat;

  /// Sets the behavior of the formatter. NB. If GNUstep has been built without the ICU library, NSNumberFormatterBehavior10_0 is currently used irrespective of this setting.
  - (void)setFormatterBehavior: (NSNumberFormatterBehavior) behavior;

  /// Sets whether thousands separator should be used, regardless of whether it is set in format. (Default is YES if explicitly set in format.)
  - (void)setHasThousandSeparators: (BOOL)flag;

  /// Set whether this format should defer to the locale in determining thousands separator and decimal point. The default is to NOT localize.
  - (void)setLocalizesFormat: (BOOL)flag;

  /// Sets maximum value that will be accepted as valid in number parsing. Default is none.
  - (void)setMaximum: (NSNumber*)aMaximum;

  /// Sets minimum value that will be accepted as valid in number parsing. Default is none.
  - (void)setMinimum: (NSNumber*)aMinimum;

  /// Sets format used for negative numbers. See class description for more information.
  - (void)setNegativeFormat: (NSString*)aFormat;

  /// Sets format used for positive numbers. See class description for more information.
  - (void)setPositiveFormat: (NSString*)aFormat;

  /// Sets object specifying the rounding behavior used when truncating decimal digits in formats. Default is [NSDecimalNumberHandler+defaultDecimalNumberHandler].
  - (void)setRoundingBehavior: (NSDecimalNumberHandler*)newRoundingBehavior;

  /// Sets the attributes to apply to negative values (whole string), when -attributedStringForObjectValue:withDefaultAttributes: is called. Default is none.
  - (void)setTextAttributesForNegativeValues: (NSDictionary*)newAttributes;

  /// Sets the attributes to apply to positive values (whole string), when -attributedStringForObjectValue:withDefaultAttributes: is called. Default is none.
  - (void)setTextAttributesForPositiveValues: (NSDictionary*)newAttributes;

  /// Sets thousands separator used; default is ','.
  - (void)setThousandSeparator: (NSString*)newSeparator;

  /// Returns the string version of this number based on the format specified.
  - (NSString *)stringFromNumber: (NSNumber *) number;

  /// Returns the attributes to apply to negative values (whole string), when -attributedStringForObjectValue:withDefaultAttributes: is called. Default is none.
  - (NSDictionary*)textAttributesForNegativeValues;

  /// Returns the attributes to apply to positive values (whole string), when -attributedStringForObjectValue:withDefaultAttributes: is called. Default is none.
  - (NSDictionary*)textAttributesForPositiveValues;

  /// Returns thousands separator used; default is ','.
  - (NSString*)thousandSeparator;

@end
