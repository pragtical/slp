#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSScanner`. Include `<Foundation/Foundation.h>`.
@interface NSScanner : NSObject

  /// Creating an NSScanner
  + (id)localizedScannerWithString: (NSString*)aString;

  /// Create and return a scanner that scans aString. Uses -initWithString: and with no locale set.
  + (id)scannerWithString: (NSString*)aString;

  /// If the scanner is set to be case-sensitive in its scanning of the string (other than characters to be skipped), this method returns YES, otherwise it returns NO. The default is for a scanner to not be case sensitive.
  - (BOOL)caseSensitive;

  /// Returns a set of characters containing those characters that the scanner ignores when starting any scan operation. Once a character not in this set has been encountered during an operation, skipping is finished, and any further characters from this set that are found are scanned normally. The default for this is the whitespaceAndNewlineCharacterSet.
  - (NSCharacterSet*)charactersToBeSkipped;

  /// Initialises the scanner to scan aString. The GNUstep implementation may make an internal copy of the original string - so it is not safe to assume that if you modify a mutable string that you initialised a scanner with, the changes will be visible to the scanner. Returns the scanner object.
  - (id)initWithString: (NSString*)aString;

  /// Returns YES if no more characters remain to be scanned. Returns YES if all characters remaining to be scanned are to be skipped. Returns NO if there are characters left to scan.
  - (BOOL)isAtEnd;

  /// Returns the locale set for the scanner, or nil if no locale has been set. A scanner uses it's locale to alter the way it handles scanning - it uses the NSDecimalSeparator value for scanning numbers.
  - (NSDictionary*)locale;

  /// After initial skipping (if any), this method scans any characters from aSet, terminating when a character not in the set is found. Returns YES if any character is scanned, NO otherwise. If value is not null, any character scanned are stored in a string returned in this location.
  - (BOOL)scanCharactersFromSet: (NSCharacterSet*)aSet intoString: (NSString**)value;

  /// After initial skipping (if any), this method scans a decimal value, placing it in value if that is not null. The decimal separator from the locale is honoured, as is a trailing 'e' or 'E' exponent. Returns YES if anything is scanned, NO otherwise.
  - (BOOL)scanDecimal: (NSDecimal*)value;

  /// After initial skipping (if any), this method scans a double value, placing it in doubleValue if that is not null. Returns YES if anything is scanned, NO otherwise. On overflow, HUGE_VAL or - HUGE_VAL is put into doubleValue On underflow, 0.0 is put into doubleValue Scans past any excess digits
  - (BOOL)scanDouble: (double*)value;

  /// After initial skipping (if any), this method scans a float value, placing it in floatValue if that is not null. Returns YES if anything is scanned, NO otherwise. On overflow, HUGE_VAL or - HUGE_VAL is put into floatValue On underflow, 0.0 is put into floatValue Scans past any excess digits
  - (BOOL)scanFloat: (float*)value;

  /// Not implemented
  - (BOOL)scanHexDouble: (double *)result;

  /// Not implemented
  - (BOOL)scanHexFloat: (float *)result;

  /// After initial skipping (if any), this method scans a hexadecimal integer value (optionally prefixed by "0x" or "0X"), placing it in intValue if that is not null. Returns YES if anything is scanned, NO otherwise. On overflow, INT_MAX or INT_MIN is put into intValue Scans past any excess digits
  - (BOOL)scanHexInt: (unsigned int*)value;

  /// After initial skipping (if any), this method scans a hexadecimal long long value (optionally prefixed by "0x" or "0X"), placing it in longLongValue if that is not null. Returns YES if anything is scanned, NO otherwise. On overflow, ULLONG_MAX or ULLONG_MAX is put into longLongValue Scans past any excess digits
  - (BOOL)scanHexLongLong: (unsigned long long*)value;

  /// Scanning a string
  - (BOOL)scanInt: (int*)value;

  /// Not implemented
  - (BOOL)scanInteger: (NSInteger *)value;

  /// Configuring an NSScanner
  - (NSUInteger)scanLocation;

  /// After initial skipping (if any), this method scans a long decimal integer value placing it in longLongValue if that is not null. Returns YES if anything is scanned, NO otherwise. On overflow, LLONG_MAX or LLONG_MIN is put into longLongValue Scans past any excess digits
  - (BOOL)scanLongLong: (long long*)value;

  /// After initial skipping (if any), this method scans an unsigned integer placing it in value if that is not null. If the number begins with "0x" or "0X" it is treated as hexadecimal, otherwise if the number begins with "0" it is treated as octal, otherwise the number is treated as decimal. Returns YES if anything is scanned, NO otherwise. On overflow, UINT_MAX is put into value Scans past any excess digits
  - (BOOL)scanRadixUnsignedInt: (unsigned int*)value;

  /// After initial skipping (if any), this method scans an unsigned long long integer placing it in value if that is not null. If the number begins with "0x" or "0X" it is treated as hexadecimal, otherwise if the number begins with "0" it is treated as octal, otherwise the number is treated as decimal. Returns YES if anything is scanned, NO otherwise. On overflow, ULLONG_MAX is put into value Scans past any excess digits
  - (BOOL)scanRadixUnsignedLongLong: (unsigned long long*)value;

  /// After initial skipping (if any), this method scans for string and places the characters found in value if that is not null. Returns YES if anything is scanned, NO otherwise.
  - (BOOL)scanString: (NSString*)string intoString: (NSString**)value;

  /// After initial skipping (if any), this method scans characters until it finds one in set . The scanned characters are placed in stringValue if that is not null. Returns YES if anything is scanned, NO otherwise.
  - (BOOL)scanUpToCharactersFromSet: (NSCharacterSet*)aSet intoString: (NSString**)value;

  /// After initial skipping (if any), this method scans characters until it finds string. The scanned characters are placed in value if that is not null. If string is not found, all the characters up to the end of the scanned string will be returned. Returns YES if anything is scanned, NO otherwise. NB. If the current scanner location points to a copy of string, or points to skippable characters immediately before a copy of string then this method returns NO since it finds no characters to store in value before it finds string. To count the occurrences of string, this should be used in conjunction with the -scanString:intoString: method. NSString *ch = @"["; unsigned total = 0; [scanner scanUpToString: ch intoString: NULL]; while ([scanner scanString: ch intoString: NULL] == YES) { total++; [scanner scanUpToString: ch intoString: NULL]; } NSLog(@"total %d", total);
  - (BOOL)scanUpToString: (NSString*)string intoString: (NSString**)value;

  /// Sets the case sensitivity of the scanner. Case sensitivity governs matching of characters being scanned, but does not effect the characters in the set to be skipped. The default is for a scanner to not be case sensitive.
  - (void)setCaseSensitive: (BOOL)flag;

  /// Sets the set of characters that the scanner will skip over at the start of each scanning operation to be skipSet . Skipping is performed by literal character matching - the case sensitivity of the scanner does not effect it. If this is set to nil, no skipping is done. The default for this is the whitespaceAndNewlineCharacterSet.
  - (void)setCharactersToBeSkipped: (NSCharacterSet *)aSet;

  /// This method sets the locale used by the scanner to aLocale . The locale may be set to nil.
  - (void)setLocale:(NSDictionary*)localeDictionary;

  /// This method sets the location in the scanned string at which the next scan operation begins. Raises an NSRangeException if index is beyond the end of the scanned string.
  - (void)setScanLocation: (NSUInteger)anIndex;

  /// Getting an NSScanner's string
  - (NSString*)string;

@end
