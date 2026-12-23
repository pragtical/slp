#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLAuthenticationChallenge`. Include `<Foundation/Foundation.h>`.
@interface NSURLAuthenticationChallenge : NSObject

  /// Returns the error with which the reciver was initialised or nil if it was not initialised with an error. The error may indicate the nature of the authentication failure.
  - (NSError *)error;

  /// Returns the response with which the receiver was initialised. This response contains the authentication failure corresponding to this challenge object. If there was no failure or response, returns nil.
  - (NSURLResponse *)failureResponse;

  /// Initialises a new challenge by copying information from an old one.
  - (id)initWithAuthenticationChallenge: (NSURLAuthenticationChallenge *)challenge sender: (id<NSURLAuthenticationChallengeSender>)sender;

  /// Returns the receiver initialised in the specified protection space and with the specified credential. The previousFailureCount says how many requests have failed the challenge and response provide information about the last failure (which caused this challenge to be created). The error provides information about the authentication failure and the sender is the object to receive callbacks.
  - (id)initWithProtectionSpace: (NSURLProtectionSpace *)space proposedCredential: (NSURLCredential *)credential previousFailureCount: (NSInteger)previousFailureCount failureResponse: (NSURLResponse *)response error: (NSError *)error sender: (id<NSURLAuthenticationChallengeSender>)sender;

  /// Returns the count of failed authentication attempts.
  - (NSInteger)previousFailureCount;

  /// Returns a proposed credential to answer the challenge. If there is no credential available, this returns nil. The credential may come from storage or from the URL itsself.
  - (NSURLCredential *)proposedCredential;

  /// Returns the protection space needing authentication.
  - (NSURLProtectionSpace *)protectionSpace;

  /// Returns the sender of the challenge ... the object to which callbacks should be made while processing the challenge.
  - (id<NSURLAuthenticationChallengeSender>)sender;

@end
