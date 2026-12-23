#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDecimalNumberHandler`. Include `<Foundation/Foundation.h>`.
@interface NSDecimalNumberHandler : NSObject

  /// Constructor setting all behavior. (For more precise control over error handling, create your own class implementing the [(NSDecimalNumberBehaviors)] protocol.)
  + (id)decimalNumberHandlerWithRoundingMode: (NSRoundingMode)roundingMode scale: (short)scale raiseOnExactness: (BOOL)raiseOnExactness raiseOnOverflow: (BOOL)raiseOnOverflow raiseOnUnderflow: (BOOL)raiseOnUnderflow raiseOnDivideByZero: (BOOL)raiseOnDivideByZero;

  /// Provides an instance implementing the default behavior for the [NSDecimalNumber] class. 38 decimal digits, rounded to closest return value ( NSRoundPlain ). Exceptions raised on overflow, underflow, and divide by zero.
  + (id)defaultDecimalNumberHandler;

  /// Initializer setting all behavior. (For more precise control over error handling, create your own class implementing the [(NSDecimalNumberBehaviors)] protocol.)
  - (id)initWithRoundingMode: (NSRoundingMode)roundingMode scale: (short)scale raiseOnExactness: (BOOL)raiseOnExactness raiseOnOverflow: (BOOL)raiseOnOverflow raiseOnUnderflow: (BOOL)raiseOnUnderflow raiseOnDivideByZero: (BOOL)raiseOnDivideByZero;

@end
