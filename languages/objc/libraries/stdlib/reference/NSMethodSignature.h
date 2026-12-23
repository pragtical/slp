#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMethodSignature`. Include `<Foundation/Foundation.h>`.
@interface NSMethodSignature : NSObject

  /// Build a method signature directly from string description of return type and argument types, using the Objective-C @encode(...) type codes.
  + (NSMethodSignature*)signatureWithObjCTypes: (const char*)t;

  /// Number of bytes that the full set of arguments occupies on the stack, which is platform(hardware)-dependent.
  - (NSUInteger)frameLength;

  /// Returns Objective-C @encode(...) compatible string. Arguments are numbered starting from 0, including the implicit arguments self (type id , at position 0) and _cmd (type SEL , at position 1). Type strings may include leading type qualifiers.
  - (const char*)getArgumentTypeAtIndex: (NSUInteger)index;

  /// Pertains to distributed objects; method is asynchronous when invoked and return should not be waited for.
  - (BOOL)isOneway;

  /// Number of bytes that the return value occupies on the stack, which is platform(hardware)-dependent.
  - (NSUInteger)methodReturnLength;

  /// Returns an Objective-C @encode(...) compatible string describing the return type of the method. This may include type qualifiers.
  - (const char*)methodReturnType;

  /// Returns number of arguments to method, including the implicit self and _cmd .
  - (NSUInteger)numberOfArguments;

@end
