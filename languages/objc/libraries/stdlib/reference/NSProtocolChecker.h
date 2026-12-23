#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSProtocolChecker`. Include `<Foundation/Foundation.h>`.
@interface NSProtocolChecker : NSProxy

  /// Allocates and initializes an NSProtocolChecker instance by calling -initWithTarget:protocol: Autoreleases and returns the new instance.
  + (id)protocolCheckerWithTarget: (NSObject*)anObject protocol: (Protocol*)aProtocol;

  /// Forwards any message to the delegate if the method is declared in the checker's protocol; otherwise raises an NSInvalidArgumentException .
  - (void)forwardInvocation: (NSInvocation*)anInvocation;

  /// Initializes a newly allocated NSProtocolChecker instance that will forward any messages in the aProtocol protocol to anObject, its delegate. Thus, the checker can be vended in lieu of anObject to restrict the messages that can be sent to anObject. If any method in the protocol returns anObject, the checker will replace the returned value with itself rather than the target object. Returns the new instance.
  - (id)initWithTarget: (NSObject*)anObject protocol: (Protocol*)aProtocol;

  /// Returns the protocol object the checker uses to verify whether a given message should be forwarded to its delegate.
  - (Protocol*)protocol;

  /// Returns the target of the NSProtocolChecker.
  - (NSObject*)target;

@end
