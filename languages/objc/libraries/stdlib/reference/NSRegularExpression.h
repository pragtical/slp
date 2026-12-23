#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSRegularExpression`. Include `<Foundation/Foundation.h>`.
@interface NSRegularExpression : NSObject

  /// In the GNUstep implementation this method is the fundametal primitive (unlike OSX which depends on blocks) upon which other methods are based. Its behavior is like that of the -enumerateMatchesInString:options:range:usingBlock: method, except that it uses a callback rather than a block, and the callback is supplied with the context value specified as an argument to this method. The operation of the method is basically to call the supplied callback function for each match of the expression in the string. The callback may set the flag pointed to by stop to YES to cancel the enumeration at that point. Setting the NSMatchingReportProgress option asks the underlying ICU code to call the callback at additional points during long operations (passing nil for the match information and NSMatchingProgress for the flags) so that the callback can terminate the enumeration earlier. Setting the NSMatchingReportCompletion option causes the callback to be called once after the last match (with nil match information and the NSMatchingCompleted matching flag as well as any additional flags from NSMatchingHitEnd, NSMatchingRequiredEnd, or NSMatchingInternalError).
  - (void)enumerateMatchesInString: (NSString*)string options: (NSMatchingOptions)options range: (NSRange)range callback: (GSRegexEnumerationCallback)handler context: (void*)context;

  /// The remaining methods are all meant (by Apple) to be wrappers around the primitive method that takes a block argument. To avoid compiler dependency we use the more portable GNUstep specific primitive.
  - (NSUInteger)numberOfMatchesInString: (NSString*)string options: (NSMatchingOptions)options range: (NSRange)range;

@end
