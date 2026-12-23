#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMutableSet`. Include `<Foundation/Foundation.h>`.
@interface NSMutableSet

  /// Evaluate each object in the set using the specified predicate and remove each objects which evaluates to NO.
  - (void)filterUsingPredicate: (NSPredicate *)predicate;

@end
