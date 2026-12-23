#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSException`. Include `<Foundation/Foundation.h>`.
@interface NSException : NSObject

  /// Create an an exception object with a name, reason and a dictionary userInfo which can be used to provide additional information or access to objects needed to handle the exception. After the exception is created you must -raise it.
  + (NSException*)exceptionWithName: (NSString*)name reason: (NSString*)reason userInfo: (NSDictionary*)userInfo;

  /// Creates an exception with a name and a reason using the format string and any additional arguments. The exception is then raised using the -raise method.
  + (void)raise: (NSString*)name format: (NSString*)format,...;

  /// Creates an exception with a name and a reason string using the format string and additional arguments specified as a variable argument list argList. The exception is then raised using the -raise method.
  + (void)raise: (NSString*)name format: (NSString*)format arguments: (va_list)argList;

  /// Returns an array of the call stack return addresses at the point when the exception was raised. Re-raising the exception does not change this value.
  - (NSArray*)callStackReturnAddresses;

  /// Returns an array of the symbolic names of the call stack return addresses. Note that, on some platforms, symbols are only exported in position-independent code and so these may only return numeric addresses for code in static libraries or the main application.
  - (NSArray*)callStackSymbols;

  /// Initializes a newly allocated NSException object with a name, reason and a dictionary userInfo.
  - (id)initWithName: (NSString*)name reason: (NSString*)reason userInfo: (NSDictionary*)userInfo;

  /// Returns the name of the exception.
  - (NSString*)name;

  /// Raises the exception. All code following the raise will not be executed and program control will be transfered to the closest calling method which encapsulates the exception code in an NS_DURING macro. If the exception was not caught in a macro, the currently set uncaught exception handler is called to perform final logging and the program is then terminated. If the uncaught exception handler fails to terminate the program, then the default behavior is to terminate the program as soon as the uncaught exception handler function returns. NB. all other exception raising methods call this one, so if you want to set a breakpoint when debugging, set it in this method.
  - (void)raiseGS_NORETURN_METHOD;

  /// Returns the exception reason.
  - (NSString*)reason;

  /// Returns the exception userInfo dictionary.
  - (NSDictionary*)userInfo;

@end
