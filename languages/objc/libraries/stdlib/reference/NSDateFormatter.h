#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDateFormatter`. Include `<Foundation/Foundation.h>`.
@interface NSDateFormatter : NSFormatter

  /// Returns whether initialized to support natural language formatting. If YES, string-to-object conversion will attempt to process strings as natural language dates, such as "yesterday", or "first Tuesday of next month" if straight format-based conversion fails.
  - (BOOL)allowsNaturalLanguage;

  /// Returns format string initialized with, specifying how dates are formatted, for object-to-string conversion, and how they are parsed, for string-to-object conversion. For example, @"%b %d, %Y" specifies strings similar to "June 18, 1991".
  - (NSString *)dateFormat;

  /// Initialize with given specifier string format. See class description for how to specify a format string. If flag is YES, string-to-object conversion will attempt to process strings as natural language dates, such as "yesterday", or "first Tuesday of next month" if straight format-based conversion fails.
  - (id)initWithDateFormat: (NSString *)format allowNaturalLanguage: (BOOL)flag;

@end
