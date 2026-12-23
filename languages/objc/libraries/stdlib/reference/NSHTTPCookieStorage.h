#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSHTTPCookieStorage`. Include `<Foundation/Foundation.h>`.
@interface NSHTTPCookieStorage : NSObject

  /// Returns the shared instance.
  + (NSHTTPCookieStorage *)sharedHTTPCookieStorage;

  /// Returns the current cookie accept policy.
  - (NSHTTPCookieAcceptPolicy)cookieAcceptPolicy;

  /// Returns an array of all managed cookies.
  - (NSArray *)cookies;

  /// Returns an array of all known cookies to send to URL.
  - (NSArray *)cookiesForURL: (NSURL *)URL;

  /// Deletes cookie from the shared store.
  - (void)deleteCookie: (NSHTTPCookie *)cookie;

  /// Sets a cookie in the store, replacing any existing cookie with the same name, domain and path.
  - (void)setCookie: (NSHTTPCookie *)cookie;

  /// Sets the current cookie accept policy.
  - (void)setCookieAcceptPolicy: (NSHTTPCookieAcceptPolicy)cookieAcceptPolicy;

  /// Adds to the shared store following the policy for NSHTTPCookieAcceptPolicyOnlyFromMainDocumentDomain
  - (void)setCookies: (NSArray *)cookies forURL: (NSURL *)URL mainDocumentURL: (NSURL *)mainDocumentURL;

@end
