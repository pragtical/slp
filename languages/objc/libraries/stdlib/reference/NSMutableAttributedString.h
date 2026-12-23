#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMutableAttributedString`. Include `<Foundation/Foundation.h>`.
@interface NSMutableAttributedString : NSAttributedString

  /// Adds attribute applying to given range.
  - (void)addAttribute: (NSString*)name value: (id)value range: (NSRange)aRange;

  /// Add attributes to apply over given range.
  - (void)addAttributes: (NSDictionary*)attributes range: (NSRange)aRange;

  /// Appends attributed string to end of this one, preserving attributes.
  - (void)appendAttributedString: (NSAttributedString*)attributedString;

  /// Call before executing a collection of changes, for optimization.
  - (void)beginEditing;

  /// Removes characters and attributes applying to them.
  - (void)deleteCharactersInRange: (NSRange)aRange;

  /// Call after executing a collection of changes, for optimization.
  - (void)endEditing;

  /// Inserts attributed string within this one, preserving attributes.
  - (void)insertAttributedString: (NSAttributedString*)attributedString atIndex: (NSUInteger)index;

  /// Returns mutable version of the underlying string.
  - (NSMutableString*)mutableString;

  /// Removes given attribute from aRange.
  - (void)removeAttribute: (NSString*)name range: (NSRange)aRange;

  /// Replaces substring and attributes.
  - (void)replaceCharactersInRange: (NSRange)aRange withAttributedString: (NSAttributedString*)attributedString;

  /// Replaces substring; replacement is granted attributes equal to those of the first character of the portion replaced.
  - (void)replaceCharactersInRange: (NSRange)aRange withString: (NSString*)aString;

  /// Replaces entire contents (so this object can be reused).
  - (void)setAttributedString: (NSAttributedString*)attributedString;

  /// Sets attributes to apply over range, replacing any previous attributes.
  - (void)setAttributes: (NSDictionary*)attributes range: (NSRange)aRange;

@end
