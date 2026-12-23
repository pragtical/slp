#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSByteCountFormatter`. Include `<Foundation/Foundation.h>`.
@interface NSByteCountFormatter : NSFormatter

  /// Beta methods... - (NSString *) stringFromMeasurement: (NSMeasurement *)measurement; End beta methods.
  - (NSString *)stringFromByteCount: (long long)byteCount;

@end
