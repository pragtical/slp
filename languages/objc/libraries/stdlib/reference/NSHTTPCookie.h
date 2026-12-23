#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSHTTPCookie`. Include `<Foundation/Foundation.h>`.
@interface NSHTTPCookie : NSObject

  /// Allocates and returns an autoreleasd instance using -initWithProperties: to initialise it from properties.
  + (id)cookieWithProperties: (NSDictionary *)properties;

  /// Returns an array of cookies parsed from the headerFields and URL (assuming that the headerFields came from a response to a request sent to the URL). The headerFields dictionary must contain at least all the headers relevant to cookie setting ... other headers are ignored.
  + (NSArray *)cookiesWithResponseHeaderFields: (NSDictionary *)headerFields forURL: (NSURL *)URL;

  /// Returns a dictionary of header fields that can be used to add the specified cookies to a request.
  + (NSDictionary *)requestHeaderFieldsWithCookies: (NSArray *)cookies;

  /// Returns a string which may be used to describe the cookie to the user, or nil if no comment is set.
  - (NSString *)comment;

  /// Returns a URL where the user can find out about the cookie, or nil if no comment URL is set.
  - (NSURL *)commentURL;

  /// Returns the domain to which the cookie should be sent. If there is a leading dot then subdomains should also receive the cookie as specified in RFC 2965.
  - (NSString *)domain;

  /// Returns the expiry date of the receiver or nil if there is no such date.
  - (NSDate *)expiresDate;

  /// Initialises the receiver with a dictionary of properties. Unrecognised keys are ignored. Returns nil if a required key is missing or if an illegal value is specified for a key. NSHTTPCookieComment The [NSString] comment for the cookie (if any). This is nil by default and for unversioned cookies. NSHTTPCookieCommentURL The [NSString] or [NSURL] URL to get the comment for the cookie. This is nil by default and for unversioned cookies. NSHTTPCookieDomain The [NSString] specified the domain to which the cookie applies. This is extracted from NSHTTPCookieOriginURL if not specified. NSHTTPCookieDiscard A [NSString] (either TRUE or FALSE) saying whether the cookie is to be discarded when the session ends. Defaults to FALSE except for versioned cookies where NSHTTPCookieMaximumAge is unspecified. NSHTTPCookieExpires The [NSDate] or [NSString] (format Wdy, DD-Mon-YYYY HH:MM:SS GMT) specifying when an unversioned cookie expires and ignored for versioned cookies. NSHTTPCookieMaximumAge An [NSString] containing an integer value specifying the longest time (in seconds) for which the cookie is valid. This defaults to zero and is only meaningful for versioned cookies. NSHTTPCookieName An [NSString] ... obvious ... no default value. NSHTTPCookieOriginURL An [NSString] or [NSURL] specifying the URL which set the cookie. Must be supplied if NSHTTPCookieDomain is not. NSHTTPCookiePath An [NSString] specifying the path from the cookie. If unspecified this value is determined from NSHTTPCookieOriginURL or defaults to '/'. NSHTTPCookiePort An [NSString] containing a comma separated list of integer port numbers. This is valid for versioned cookies and defaults to an empty string. NSHTTPCookieSecure An [NSString] saying whether the cookie may be sent over insecure connections. The default is FALSE meaning that it may be sent insecurely. NSHTTPCookieValue An [NSString] containing the whole value of the cooke. This parameter must be provided. NSHTTPCookieVersion An [NSString] specifying the cookie version ... for an unversioned cookie (the default) this is '0'. Also supports version '1'.
  - (id)initWithProperties: (NSDictionary *)properties;

  /// Returns the name of the receiver.
  - (NSString *)name;

  /// Returns the URL path within the cookie's domain for which this cookie must be sent.
  - (NSString *)path;

  /// Returns the list of ports to which the receiver should be sent, or nil if the cookie can be used for any port.
  - (NSArray *)portList;

  /// Returns a dictionary representation of the receiver which could be used as the argument for -initWithProperties: to recreate a copy of the receiver.
  - (NSDictionary *)properties;

  /// Returns the value of the receiver.
  - (NSString *)value;

  /// Returns 0 for an unversioned Netscape style cookie or a positive integer for a versioned cookie.
  - (NSUInteger)version;

@end
