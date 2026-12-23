#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLResponse`. Include `<Foundation/Foundation.h>`.
@interface NSURLResponse : NSObject

  /// Returns the receiver's MIME type.
  - (NSString *)MIMEType;

  /// Returns the receiver's URL.
  - (NSURL *)URL;

  /// Returns the expected content length of the receiver or -1 if there is no idea of what the content length might be. This value is advisory, not a definitive length.
  - (long long)expectedContentLength;

  /// Initialises the receiver with the URL, MIMEType, expected length and text encoding name provided.
  - (id)initWithURL: (NSURL *)URL MIMEType: (NSString *)MIMEType expectedContentLength: (NSInteger)length textEncodingName: (NSString *)name;

  /// Initialises the receiver with the URL, statusCode, HTTPVersion, and headerFields provided.
  - (id)initWithURL: (NSURL*)URL statusCode: (NSInteger)statusCode HTTPVersion: (NSString*)HTTPVersion headerFields: (NSDictionary*)headerFields;

  /// Returns a suggested file name for storing the response data, with suggested names being found in the following order: content-disposition header last path component of URL host name from URL 'unknown' If possible, an extension based on the MIME type of the response is also appended. The result should always be a valid file name.
  - (NSString *)suggestedFilename;

  /// Returns the name of the character set used where response data is text
  - (NSString *)textEncodingName;

@end
