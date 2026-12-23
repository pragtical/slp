#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSHTTPURLResponse`. Include `<Foundation/Foundation.h>`.
@interface NSHTTPURLResponse : NSURLResponse

  /// Returns a string representation of a status code.
  + (NSString *)localizedStringForStatusCode: (NSInteger)statusCode;

  /// Returns a dictionary containing all the HTTP header fields.
  - (NSDictionary *)allHeaderFields;

  /// Returns the HTTP status code for the response.
  - (NSInteger)statusCode;

@end
