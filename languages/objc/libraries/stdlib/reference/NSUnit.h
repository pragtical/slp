#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnit`. Include `<Foundation/Foundation.h>`.
@interface NSUnit : NSObject

  /// Initialize an NSUnit instance.
  - (instancetype)init;

  /// Initialize NSUnit with a given symbol.
  - (instancetype)initWithSymbol: (NSString*)symbol;

  /// The symbol used by a given unit.
  - (NSString*)symbol;

@end
