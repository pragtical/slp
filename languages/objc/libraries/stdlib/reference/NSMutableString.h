#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMutableString`. Include `<Foundation/Foundation.h>`.
@interface NSMutableString : NSString

  /// Constructs an empty string.
  + (instancetype)string;

  /// Create a string based on the given C (char[]) string, which should be null-terminated and encoded in the default C string encoding. (Characters will be converted to unicode representation internally.)
  + (instancetype _Nullable)stringWithCString: (const char*)byteString;

  /// Create a string based on the given C (char[]) string, which may contain null bytes and should be encoded in the default C string encoding. (Characters will be converted to unicode representation internally.)
  + (instancetype _Nullable)stringWithCString: (const char*)byteString length: (NSUInteger)length;

  /// Constructs an empty string with initial buffer size of capacity.
  + (NSMutableString*)stringWithCapacity: (NSUInteger)capacity;

  /// Load contents of file at path into a new string. Will interpret file as containing direct unicode if it begins with the unicode byte order mark, else converts to unicode using default C string encoding.
  + (instancetype _Nullable)stringWithContentsOfFile: (NSString*)path;

  /// Creates a new string using C printf-style formatting. First argument should be a constant format string, like ' @"float val = %f" ', remaining arguments should be the variables to print the values of, comma-separated.
  + (instancetype)stringWithFormat: (NSString*)format, ...;

  /// Modifies this string by appending aString.
  - (void)appendString: (NSString*)aString;

  /// Modifies this instance by deleting specified range of characters.
  - (void)deleteCharactersInRange: (NSRange)range;

  /// Constructs an empty string with initial buffer size of capacity. Calls -init (which does nothing but maintain MacOS-X compatibility), and needs to be re-implemented in subclasses in order to have all other initialisers work.
  - (instancetype)initWithCapacity: (NSUInteger)capacity;

  /// Modifies this instance by inserting aString at loc.
  - (void)insertString: (NSString*)aString atIndex: (NSUInteger)loc;

  /// Modifies this instance by deleting characters in range and then inserting aString at its beginning.
  - (void)replaceCharactersInRange: (NSRange)range withString: (NSString*)aString;

  /// Replaces all occurrences of the replace string with the by string, for those cases where the entire replace string lies within the specified searchRange value. The value of opts determines the direction of the search is and whether only leading/trailing occurrences (anchored search) of replace are substituted. Raises NSInvalidArgumentException if either string argument is nil. Raises NSRangeException if part of searchRange is beyond the end of the receiver.
  - (NSUInteger)replaceOccurrencesOfString: (NSString*)replace withString: (NSString*)by options: (NSUInteger)opts range: (NSRange)searchRange;

  /// Modifies this instance by replacing contents with those of aString.
  - (void)setString: (NSString*)aString;

@end
