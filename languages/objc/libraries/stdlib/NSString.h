#import <Foundation/Foundation.h>

/// Immutable text represented by a sequence of UTF-16 code units.
@interface NSString

  /// Count UTF-16 code units. A character may use more than one unit.
  @property (readonly) NSUInteger length;

  /// Return a copy with letters converted to uppercase.
  @property (readonly) NSString * uppercaseString;

  /// Return a copy with letters converted to lowercase.
  @property (readonly) NSString * lowercaseString;

  /// Check whether the receiver starts with the supplied string.
  - (BOOL)hasPrefix:(NSString *)prefix;

  /// Check whether the receiver ends with the supplied string.
  - (BOOL)hasSuffix:(NSString *)suffix;

  /// Compare the contents of two strings. Pointer equality alone does not compare their text.
  - (BOOL)isEqualToString:(NSString *)other;

  /// Split the receiver at each occurrence of the separator, preserving empty components.
  - (NSArray *)componentsSeparatedByString:(NSString *)separator;

@end
