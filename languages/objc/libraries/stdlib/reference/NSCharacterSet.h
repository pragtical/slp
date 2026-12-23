#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSCharacterSet`. Include `<Foundation/Foundation.h>`.
@interface NSCharacterSet : NSObject

  /// Returns allowed characters for URL fragment component.
  + (NSCharacterSet*)URLFragmentAllowedCharacterSet;

  /// Returns allowed characters for URL host component.
  + (NSCharacterSet*)URLHostAllowedCharacterSet;

  /// Returns allowed characters for URL password component.
  + (NSCharacterSet*)URLPasswordAllowedCharacterSet;

  /// Returns allowed characters for URL path component.
  + (NSCharacterSet*)URLPathAllowedCharacterSet;

  /// Returns allowed characters for URL query component.
  + (NSCharacterSet*)URLQueryAllowedCharacterSet;

  /// Returns allowed characters for URL USER component.
  + (NSCharacterSet*)URLUserAllowedCharacterSet;

  /// Returns a character set containing letters, numbers, and diacritical marks. Note that "letters" includes all alphabetic as well as Chinese characters, etc..
  + (NSCharacterSet*)alphanumericCharacterSet;

  /// Returns a character set containing letters in the unicode Titlecase category.
  + (NSCharacterSet*)capitalizedLetterCharacterSet;

  /// Returns a character set containing characters as encoded in the data object (8192 bytes)
  + (NSCharacterSet*)characterSetWithBitmapRepresentation: (NSData*)data;

  /// Returns set with characters in aString, or empty set for empty string. Raises an exception if given a nil string.
  + (NSCharacterSet*)characterSetWithCharactersInString: (NSString*)aString;

  /// Initializes from a bitmap (8192 bytes representing 65536 values). Each bit set in the bitmap represents the fact that a character at that position in the unicode base plane exists in the characterset. File must have extension " .bitmap ". To get around this load the file into data yourself and use [NSCharacterSet -characterSetWithBitmapRepresentation].
  + (NSCharacterSet*)characterSetWithContentsOfFile: (NSString*)aFile;

  /// Returns set containing unicode index range given by aRange.
  + (NSCharacterSet*)characterSetWithRange: (NSRange)aRange;

  /// Returns a character set containing control and format characters.
  + (NSCharacterSet*)controlCharacterSet;

  /// Returns a character set containing characters that represent the decimal digits 0 through 9.
  + (NSCharacterSet*)decimalDigitCharacterSet;

  /// Returns a character set containing individual characters that can be represented also by a composed character sequence.
  + (NSCharacterSet*)decomposableCharacterSet;

  /// Returns a character set containing unassigned and explicitly illegal character values.
  + (NSCharacterSet*)illegalCharacterSet;

  /// Returns a character set containing letters, including all alphabetic as well as Chinese characters, etc..
  + (NSCharacterSet*)letterCharacterSet;

  /// Returns a character set that contains the lowercase characters. This set does not include caseless characters, only those that have corresponding characters in uppercase and/or titlecase.
  + (NSCharacterSet*)lowercaseLetterCharacterSet;

  /// Returns a character set containing the newline characters, values 0x000A and 0x000D and nextline 0x0085 character.
  + (NSCharacterSet*)newlineCharacterSet;

  /// Returns a character set containing characters for diacritical marks, which are usually only rendered in conjunction with another character.
  + (NSCharacterSet*)nonBaseCharacterSet;

  /// Returns a character set containing punctuation marks.
  + (NSCharacterSet*)punctuationCharacterSet;

  /// Returns a character set containing mathematical symbols, etc..
  + (NSCharacterSet*)symbolCharacterSet;

  /// Returns a character set that contains the uppercase characters. This set does not include caseless characters, only those that have corresponding characters in lowercase and/or titlecase.
  + (NSCharacterSet*)uppercaseLetterCharacterSet;

  /// Returns a character set that contains the whitespace characters, plus the newline characters, values 0x000A and 0x000D and nextline 0x0085 character.
  + (NSCharacterSet*)whitespaceAndNewlineCharacterSet;

  /// Returns a character set that contains the whitespace characters.
  + (NSCharacterSet*)whitespaceCharacterSet;

  /// Returns a bitmap representation of the receiver's character set (suitable for archiving or writing to a file), in an NSData object.
  - (NSData*)bitmapRepresentation;

  /// Returns YES if the receiver contains aCharacter , NO if it does not.
  - (BOOL)characterIsMember: (unichar)aCharacter;

  /// Returns YES if the receiver contains at least one character in the specified unicode plane.
  - (BOOL)hasMemberInPlane: (uint8_t)aPlane;

  /// Returns a character set containing only characters that the receiver does not contain.
  - (NSCharacterSet*)invertedSet;

  /// Returns YES is all the characters in aSet are present in the receiver.
  - (BOOL)isSupersetOfSet: (NSCharacterSet*)aSet;

  /// Returns YES is the specified 32-bit character is present in the receiver.
  - (BOOL)longCharacterIsMember: (UTF32Char)aCharacter;

@end
