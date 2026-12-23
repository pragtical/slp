#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLCredentialStorage`. Include `<Foundation/Foundation.h>`.
@interface NSURLCredentialStorage : NSObject

  /// Return the shared credential storage object.
  + (NSURLCredentialStorage *)sharedCredentialStorage;

  /// Returns a dictionary of dictionaries ... with [NSURLProtectionSpace] objects as the keys in the outer dictionary, and values which are dictionaries of the credentails within each protection space.
  - (NSDictionary *)allCredentials;

  /// Returns a dictionary mapping usernames to credentials for the specified protection space. Each username is a unique identifier for a credential within a protection space.
  - (NSDictionary *)credentialsForProtectionSpace: (NSURLProtectionSpace *)space;

  /// Returns the default credential for the specified protection space, or nil if none is set.
  - (NSURLCredential *)defaultCredentialForProtectionSpace: (NSURLProtectionSpace *)space;

  /// Removes the credential from both in-memory and persistent storage for the specified protection space.
  - (void)removeCredential: (NSURLCredential *)credential forProtectionSpace: (NSURLProtectionSpace *)space;

  /// Sets credential in the storage for the protection space specified. This replaces any old value with the same username.
  - (void)setCredential: (NSURLCredential *)credential forProtectionSpace: (NSURLProtectionSpace *)space;

  /// Sets the default credential for the protection space. Also calls -setCredential:forProtectionSpace: if the credential has not already been set in space.
  - (void)setDefaultCredential: (NSURLCredential *)credential forProtectionSpace: (NSURLProtectionSpace *)space;

@end
