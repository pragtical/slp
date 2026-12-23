#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSExpression`. Include `<Foundation/Foundation.h>`.
@interface NSExpression : NSObject

  /// An expression read with secure coding raises if it is evaluated before this is sent to it. Sending it allows evaluation of the expressions it is made of as well.
  - (void)allowEvaluation;

@end
