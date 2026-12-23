#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSAttributedString`. Include `<Foundation/Foundation.h>`.
@interface NSAttributedString : NSObject

  /// Returns value for given attribute at index, and, if effectiveRange is non-nil, this gets filled with a range over which this value holds. This may not be the maximum range, depending on the implementation.
  - (id)attribute: (NSString*)attributeName atIndex: (NSUInteger)index effectiveRange: (NSRange*)aRange;

  /// Returns value for given attribute at index, and, if longestEffectiveRange is non-nil, this gets filled with the range over which the attribute applies, clipped to rangeLimit.
  - (id)attribute: (NSString*)attributeName atIndex: (NSUInteger)index longestEffectiveRange: (NSRange*)aRange inRange: (NSRange)rangeLimit;

  /// Returns substring with attribute information.
  - (NSAttributedString*)attributedSubstringFromRange: (NSRange)aRange;

  /// Returns attributes and values at index, and, if effectiveRange is non-nil, this gets filled with a range over which these attributes and values still hold. This may not be the maximum range, depending on the implementation.
  - (NSDictionary*)attributesAtIndex: (NSUInteger)index effectiveRange: (NSRange*)aRange;

  /// Returns attributes and values at index, and, if longestEffectiveRange is non-nil, this gets filled with the range over which the attribute-value set is the same as at index, clipped to rangeLimit.
  - (NSDictionary*)attributesAtIndex: (NSUInteger)index longestEffectiveRange: (NSRange*)aRange inRange: (NSRange)rangeLimit;

  /// Initialize to copy of attributedString.
  - (id)initWithAttributedString: (NSAttributedString*)attributedString;

  /// Initialize to aString with no attributes.
  - (id)initWithString: (NSString*)aString;

  /// Initialize to aString with given attributes applying over full range of string.
  - (id)initWithString: (NSString*)aString attributes: (NSDictionary*)attributes;

  /// Returns whether all characters and attributes are equal between this string and otherString.
  - (BOOL)isEqualToAttributedString: (NSAttributedString*)otherString;

  /// Return length of the underlying string.
  - (NSUInteger)length;

  /// Returns the string content of the receiver. NB. this is actually a proxy to the internal content (which may change) so if you need an immutable instance you should copy the returned value, not just retain it.
  - (NSString*)string;

@end
