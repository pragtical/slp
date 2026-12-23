#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSPredicate`. Include `<Foundation/Foundation.h>`.
@interface NSPredicate : NSObject

  /// A predicate read with secure coding raises if it is evaluated before this is sent to it. Sending it to a predicate allows evaluation of its subpredicates and expressions as well.
  - (void)allowEvaluation;

@end
