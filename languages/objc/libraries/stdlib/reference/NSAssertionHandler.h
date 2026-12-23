#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSAssertionHandler`. Include `<Foundation/Foundation.h>`.
@interface NSAssertionHandler : NSObject

  /// Returns the assertion handler object for the current thread. If none exists, creates one and returns it.
  + (NSAssertionHandler*)currentHandler;

  /// Handles an assertion failure by using NSLogv() to print an error message built from the supplied arguments, and then raising an NSInternalInconsistencyException
  - (void)handleFailureInFunction: (NSString*)functionName file: (NSString*)fileName lineNumber: (NSInteger)line description: (NSString*)format,...;

  /// Handles an assertion failure by using NSLogv() to print an error message built from the supplied arguments, and then raising an NSInternalInconsistencyException
  - (void)handleFailureInMethod: (SEL)aSelector object: object file: (NSString*)fileName lineNumber: (NSInteger)line description: (NSString*)format,...;

@end
