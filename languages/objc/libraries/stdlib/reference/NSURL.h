#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURL`. Include `<Foundation/Foundation.h>`.
@interface NSURL : NSObject

  /// Create and return a URL with the supplied string, which should be a string (containing percent escape codes where necessary) conforming to the description (in RFC2396) of an absolute URL. Calls -initWithString:
  + (instancetype _Nullable)URLWithString: (NSString*)aUrlString;

  /// Create and return a URL with the supplied string, which should be a string (containing percent escape codes where necessary) conforming to the description (in RFC2396) of a relative URL. Calls -initWithString:relativeToURL:
  + (instancetype _Nullable)URLWithString: (NSString*)aUrlString relativeToURL: (NSURL *_Nullable)aBaseUrl;

  /// Create and return a file URL with the supplied path. The value of aPath must be a valid filesystem path. Calls -initFileURLWithPath: which escapes characters in the path where necessary.
  + (instancetype)fileURLWithPath: (NSString*)aPath;

  /// Create and return a file URL with the supplied path, relative to a base URL.
  + (instancetype)fileURLWithPath: (NSString *)aPath relativeToURL: (NSURL *_Nullable)baseURL;

  /// Creates a file URL using a path built from components.
  + (instancetype)fileURLWithPathComponents: (NSArray*)components;

  /// Returns a URL formed by adding a path component to the path of the receiver. See [NSString-stringByAppendingPathComponent:].
  - (NSURL*)URLByAppendingPathComponent: (NSString*)pathComponent;

  /// Returns a URL formed by adding a path component to the path of the receiver, along with a trailing slash if the component is designated a directory. See [NSString-stringByAppendingPathComponent:].
  - (NSURL *)URLByAppendingPathComponent: (NSString *)pathComponent isDirectory: (BOOL)isDirectory;

  /// Returns a URL formed by adding a path extension to the path of the receiver. See [NSString-stringByAppendingPathExtension:].
  - (NSURL*)URLByAppendingPathExtension: (NSString*)pathExtension;

  /// Returns a URL formed by removing a path component from the path of the receiver. See [NSString-stringByDeletingLastPathComponent].
  - (NSURL*)URLByDeletingLastPathComponent;

  /// Returns a URL formed by removing an extension from the path of the receiver. See [NSString-stringByDeletingPathExtension].
  - (NSURL*)URLByDeletingPathExtension;

  /// Returns self unless the receiver is a file URL, in which case it returns a URL formed by calling [NSString-stringByResolvingSymlinksInPath].
  - (NSURL*)URLByResolvingSymlinksInPath;

  /// Returns self unless the receiver is a file URL, in which case it returns a URL formed by calling [NSString-stringByStandardizingPath].
  - (NSURL*)URLByStandardizingPath;

  /// Returns an NSURLHandle instance which may be used to write data to the resource represented by the receiver URL, or read data from it. The shouldUseCache flag indicates whether a cached handle may be returned or a new one should be created.
  - (NSURLHandle*)URLHandleUsingCache: (BOOL)shouldUseCache;

  /// Returns the full string describing the receiver resolved against its base.
  - (NSString*)absoluteString;

  /// If the receiver is an absolute URL, returns self. Otherwise returns an absolute URL referring to the same resource as the receiver.
  - (NSURL*)absoluteURL;

  /// If the receiver is a relative URL, returns its base URL. Otherwise, returns nil.
  - (NSURL *_Nullable)baseURL;

  /// Attempts to load from the specified URL and provides an error response if the data is unrachable. Returns YES on success, NO on failure.
  - (BOOL)checkResourceIsReachableAndReturnError: (NSError *_Nullable *_Nullable)error;

  /// Returns the fragment portion of the receiver or nil if there is no fragment supplied in the URL. The fragment is everything in the original URL string after a '#' File URLs do not have fragments.
  - (NSString *_Nullable)fragment;

  /// Returns the host portion of the receiver or nil if there is no host supplied in the URL. Percent escape sequences in the user string are translated and the string treated as UTF8. Returns IPv6 addresses without the enclosing square brackets required (by RFC2732) in URL strings.
  - (NSString *_Nullable)host;

  /// Initialize an empty URL object.
  - (_Nonnull instancetype)init;

  /// Initialise as a file URL with the specified path (which must be a valid path on the local filesystem). Raises NSInvalidArgumentException if aPath is nil. Converts relative paths to absolute ones. Appends a trailing slash to the path when necessary if it specifies a directory. Calls -initWithScheme:host:path:
  - (instancetype)initFileURLWithPath: (NSString*)aPath;

  /// Initialise as a file URL with the specified path (which must be a valid path on the local filesystem). Raises NSInvalidArgumentException if aPath is nil. Converts relative paths to absolute ones. Appends a trailing slash to the path when necessary if it specifies a directory. Calls -initWithScheme:host:path:
  - (instancetype)initFileURLWithPath: (NSString*)aPath isDirectory: (BOOL)isDir;

  /// Initialise as a file URL with the specified path (which must be a valid path on the local filesystem) relative to the base URL. Raises NSInvalidArgumentException if aPath is nil. Converts relative paths to absolute ones. Appends a trailing slash to the path when necessary if it specifies a directory. Calls -initWithScheme:host:path:
  - (instancetype)initFileURLWithPath: (NSString *)aPath isDirectory: (BOOL)isDir relativeToURL: (NSURL *_Nullable)baseURL;

  /// Initialise as a file URL with the specified path (which must be a valid path on the local filesystem) relative to the base URL. Raises NSInvalidArgumentException if aPath is nil. Converts relative paths to absolute ones. Appends a trailing slash to the path when necessary if it specifies a directory. Calls -initWithScheme:host:path:
  - (instancetype)initFileURLWithPath: (NSString *)aPath relativeToURL: (NSURL *_Nullable)baseURL;

  /// Initialise by building a URL string from the supplied parameters and calling -initWithString:relativeToURL: This method adds percent escapes to aPath if it contains characters which need escaping. Accepts RFC2732 style IPv6 host addresses either with or without the enclosing square brackets (MacOS-X at least up to version 10.5 does not handle these correctly, but GNUstep does). Permits the 'aHost' part to contain 'username:password@host:port' or 'host:port' in addition to a simple host name or address.
  - (instancetype _Nullable)initWithScheme: (NSString*)aScheme host: (NSString *_Nullable)aHost path: (NSString*)aPath;

  /// Initialise as an absolute URL. Calls -initWithString:relativeToURL:
  - (instancetype _Nullable)initWithString: (NSString*)aUrlString;

  /// Initialised using aUrlString and aBaseUrl. The value of aBaseUrl may be nil, but aUrlString must be non-nil. Accepts RFC2732 style IPv6 host addresses. Parses a string wihthout a scheme as a simple path. Parses an empty string as an empty path. If the string cannot be parsed the method returns nil.
  - (instancetype _Nullable)initWithString: (NSString*)aUrlString relativeToURL: (NSURL *_Nullable)aBaseUrl;

  /// Returns the last (rightmost) path component of the receiver.
  - (NSString*)lastPathComponent;

  /// Loads resource data for the specified client. If shouldUseCache is YES then an attempt will be made to locate a cached NSURLHandle to provide the resource data, otherwise a new handle will be created and cached. If the handle does not have the data available, it will be asked to load the data in the background by calling its loadInBackground method. The specified client (if non-nil) will be set up to receive notifications of the progress of the background load process. The processes current run loop must be run in order for the background load operation to operate!
  - (void)loadResourceDataNotifyingClient: (id _Nullable)client usingCache: (BOOL)shouldUseCache;

  /// Returns the parameter portion of the receiver or nil if there is no parameter supplied in the URL. The parameters are everything in the original URL string after a ';' but before the query. File URLs do not have parameters.
  - (NSString *_Nullable)parameterString;

  /// Returns the password portion of the receiver or nil if there is no password supplied in the URL. Percent escape sequences in the user string are translated and the string treated as UTF8 in GNUstep but this appears to be broken in MacOS-X. NB. because of its security implications it is recommended that you do not use URLs with users and passwords unless necessary.
  - (NSString *_Nullable)password;

  /// Returns the path portion of the receiver. Replaces percent escapes with unescaped values, interpreting non-ascii character sequences as UTF8. NB. This does not conform strictly to the RFCs, in that it includes a leading slash ('/') character (whereas the path part of a URL strictly should not) and the interpretation of non-ascii character is (strictly speaking) undefined. Also, this breaks strict conformance in that a URL of file scheme is treated as having a path (contrary to RFCs)
  - (NSString*)path;

  /// Returns thepath components of the receiver. See [NSString-pathComponents].
  - (NSArray*)pathComponents;

  /// Returns the file extension (text after the rightmost dot in the path) of the receiver. see [NSString-pathExtension].
  - (NSString*)pathExtension;

  /// Returns the port portion of the receiver or nil if there is no port supplied in the URL. Percent escape sequences in the user string are translated in GNUstep but this appears to be broken in MacOS-X.
  - (NSNumber *_Nullable)port;

  /// Asks a URL handle to return the property for the specified key and returns the result.
  - (id _Nullable)propertyForKey: (NSString*)propertyKey;

  /// Returns the query portion of the receiver or nil if there is no query supplied in the URL. The query is everything in the original URL string after a '?' but before the fragment. File URLs do not have queries.
  - (NSString *_Nullable)query;

  /// Returns the path of the receiver, without taking any base URL into account. If the receiver is an absolute URL, -relativePath is the same as -path. Returns nil if there is no path specified for the URL.
  - (NSString *_Nullable)relativePath;

  /// Returns the relative portion of the URL string. If the receiver is not a relative URL, this returns the same as absoluteString.
  - (NSString*)relativeString;

  /// Loads the resource data for the represented URL and returns the result. The shouldUseCache flag determines whether data previously retrieved by an existing NSURLHandle can be used to provide the data, or if it should be refetched.
  - (NSData *_Nullable)resourceDataUsingCache: (BOOL)shouldUseCache;

  /// Returns the resource specifier of the URL ... the part which lies after the scheme.
  - (NSString*)resourceSpecifier;

  /// Returns the scheme of the receiver.
  - (NSString *_Nullable)scheme;

  /// Calls [NSURLHandle-writeProperty:forKey:] to set the named property.
  - (BOOL)setProperty: (id)property forKey: (NSString*)propertyKey;

  /// Calls [NSURLHandle-writeData:] to write the specified data object to the resource identified by the receiver URL. Returns the result.
  - (BOOL)setResourceData: (NSData*)data;

  /// Returns a URL with '/./' and '/../' sequences resolved etc.
  - (NSURL*)standardizedURL;

  /// Returns the user portion of the receiver or nil if there is no user supplied in the URL. Percent escape sequences in the user string are translated and the whole is treated as UTF8 data. NB. because of its security implications it is recommended that you do not use URLs with users and passwords unless necessary.
  - (NSString *_Nullable)user;

@end
