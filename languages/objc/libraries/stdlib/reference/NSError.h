#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSError`. Include `<Foundation/Foundation.h>`.
@interface NSError : NSObject

  /// Creates and returns an autoreleased NSError instance by calling -initWithDomain:code:userInfo:
  + (instancetype)errorWithDomain: (NSErrorDomain)aDomain code: (NSInteger)aCode userInfo: (NSDictionary *_Nullable)aDictionary;

  /// Return the error code ... which is not globally unique, just unique for a particular domain.
  - (NSInteger)code;

  /// Return the domain for this instance.
  - (NSErrorDomain)domain;

  /// Initialises the receiver using the supplied domain, code, and info. The domain must be non-nil.
  - (instancetype)initWithDomain: (NSErrorDomain)aDomain code: (NSInteger)aCode userInfo: (NSDictionary *_Nullable)aDictionary;

  /// Return a human readable description for the error. The default implementation uses the value from the user info dictionary if it is available, otherwise it generates a generic one from domain and code.
  - (NSString *)localizedDescription;

  /// Return a human readable explanation of the reason for the error (if known). This should normally be a more discursive explanation then the short one provided by the -localizedDescription method. The default implementation uses the value from the user info dictionary if it is available, otherwise it returns nil.
  - (NSString *_Nullable)localizedFailureReason;

  /// Returns an array of strings to be used as titles of buttons in an alert panel when offering the user optionbs to try to recover from the error. The default implementation uses the value from the user info dictionary if it is available, otherwise it returns nil.
  - (NSArray *_Nullable)localizedRecoveryOptions;

  /// Returns a string used as the secondary text in an alert panel, suggesting how the user might select an option to attempt to recover from the error. The default implementation uses the value from the user info dictionary if it is available, otherwise it returns nil.
  - (NSString *_Nullable)localizedRecoverySuggestion;

  /// Not yet useful in GNUstep. The default implementation uses the value from the user info dictionary if it is available, otherwise it returns nil.
  - (id _Nullable)recoveryAttempter;

  /// Return the user info for this instance (or nil if none is set) The NSLocalizedDescriptionKey should locate a human readable description in the dictionary. The NSUnderlyingErrorKey key should locate an NSError instance if an error is available describing any underlying problem.
  - (NSDictionary *_Nullable)userInfo;

@end
