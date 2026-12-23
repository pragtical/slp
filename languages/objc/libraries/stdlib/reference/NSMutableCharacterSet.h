#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMutableCharacterSet`. Include `<Foundation/Foundation.h>`.
@interface NSMutableCharacterSet : NSCharacterSet

  /// Returns allowed characters for URL fragment component.
  + (NSMutableCharacterSet*)URLFragmentAllowedCharacterSet;

  /// Returns allowed characters for URL host component.
  + (NSMutableCharacterSet*)URLHostAllowedCharacterSet;

  /// Returns allowed characters for URL password component.
  + (NSMutableCharacterSet*)URLPasswordAllowedCharacterSet;

  /// Returns allowed characters for URL path component.
  + (NSMutableCharacterSet*)URLPathAllowedCharacterSet;

  /// Returns allowed characters for URL query component.
  + (NSMutableCharacterSet*)URLQueryAllowedCharacterSet;

  /// Returns allowed characters for URL USER component.
  + (NSMutableCharacterSet*)URLUserAllowedCharacterSet;

  /// Returns a character set containing letters, numbers, and diacritical marks. Note that "letters" includes all alphabetic as well as Chinese characters, etc..
  + (NSMutableCharacterSet*)alphanumericCharacterSet;

  /// Returns a character set containing letters in the unicode Titlecase category.
  + (NSMutableCharacterSet*)capitalizedLetterCharacterSet;

  /// Returns a character set containing characters as encoded in the data object (8192 bytes)
  + (NSMutableCharacterSet*)characterSetWithBitmapRepresentation: (NSData*)data;

  /// Returns set with characters in aString, or empty set for empty string. Raises an exception if given a nil string.
  + (NSMutableCharacterSet*)characterSetWithCharactersInString: (NSString*)aString;

  /// Initializes from a bitmap (8192 bytes representing 65536 values). Each bit set in the bitmap represents the fact that a character at that position in the unicode base plane exists in the characterset. File must have extension " .bitmap ". To get around this load the file into data yourself and use [NSMutableCharacterSet -characterSetWithBitmapRepresentation].
  + (NSMutableCharacterSet*)characterSetWithContentsOfFile: (NSString*)aFile;

  /// Returns set containing unicode index range given by aRange.
  + (NSMutableCharacterSet*)characterSetWithRange: (NSRange)aRange;

  /// Returns a character set containing control and format characters.
  + (NSMutableCharacterSet*)controlCharacterSet;

  /// Returns a character set containing characters that represent the decimal digits 0 through 9.
  + (NSMutableCharacterSet*)decimalDigitCharacterSet;

  /// Returns a character set containing individual characters that can be represented also by a composed character sequence.
  + (NSMutableCharacterSet*)decomposableCharacterSet;

  /// Returns a character set containing unassigned and explicitly illegal character values.
  + (NSMutableCharacterSet*)illegalCharacterSet;

  /// Returns a character set containing letters, including all alphabetic as well as Chinese characters, etc..
  + (NSMutableCharacterSet*)letterCharacterSet;

  /// Returns a character set that contains the lowercase characters. This set does not include caseless characters, only those that have corresponding characters in uppercase and/or titlecase.
  + (NSMutableCharacterSet*)lowercaseLetterCharacterSet;

  /// Returns a character set containing the newline characters, values 0x000A and 0x000D and nextline 0x0085 character.
  + (NSMutableCharacterSet*)newlineCharacterSet;

  /// Returns a character set containing characters for diacritical marks, which are usually only rendered in conjunction with another character.
  + (NSMutableCharacterSet*)nonBaseCharacterSet;

  /// Returns a character set containing punctuation marks.
  + (NSMutableCharacterSet*)punctuationCharacterSet;

  /// Returns a character set containing mathematical symbols, etc..
  + (NSMutableCharacterSet*)symbolCharacterSet;

  /// Returns a character set that contains the uppercase characters. This set does not include caseless characters, only those that have corresponding characters in lowercase and/or titlecase.
  + (NSMutableCharacterSet*)uppercaseLetterCharacterSet;

  /// Returns a character set that contains the whitespace characters, plus the newline characters, values 0x000A and 0x000D and nextline 0x0085 character.
  + (NSMutableCharacterSet*)whitespaceAndNewlineCharacterSet;

  /// Returns a character set that contains the whitespace characters.
  + (NSMutableCharacterSet*)whitespaceCharacterSet;

  /// Adds characters specified by unicode indices in aRange to set.
  - (void)addCharactersInRange: (NSRange)aRange;

  /// Adds characters in aString to set.
  - (void)addCharactersInString: (NSString*)aString;

  /// Set intersection of character sets.
  - (void)formIntersectionWithCharacterSet: (NSCharacterSet*)otherSet;

  /// Set union of character sets.
  - (void)formUnionWithCharacterSet: (NSCharacterSet*)otherSet;

  /// Remove all characters currently in set and add all other characters.
  - (void)invert;

  /// Drop given range of characters. No error for characters not currently in set.
  - (void)removeCharactersInRange: (NSRange)aRange;

  /// Drop characters in aString. No error for characters not currently in set.
  - (void)removeCharactersInString: (NSString*)aString;

@end
