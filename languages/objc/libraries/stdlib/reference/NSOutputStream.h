#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSOutputStream`. Include `<Foundation/Foundation.h>`.
@interface NSOutputStream : NSStream

  /// Creates and returns an initialized NSOutputStream object that can write to buffer, up to a maximum of capacity bytes.
  + (id)outputStreamToBuffer: (uint8_t *)buffer capacity: (NSUInteger)capacity;

  /// Creates and returns an initialized NSOutputStream object for writing to the file specified by path.
  + (id)outputStreamToFileAtPath: (NSString *)path append: (BOOL)shouldAppend;

  /// Creates and returns an initialized NSOutputStream object that will write stream data to memory.
  + (id)outputStreamToMemory;

  /// Returns YES if the receiver can be written to, or if a write must be attempted in order to determine if space is available.
  - (BOOL)hasSpaceAvailable;

  /// Returns an initialized NSOutputStream object that can write to buffer, up to a maximum of capacity bytes.
  - (id)initToBuffer: (uint8_t *)buffer capacity: (NSUInteger)capacity;

  /// Returns an initialized NSOutputStream object for writing to the file specified by path. If shouldAppend is YES, newly written data will be appended to any existing file contents.
  - (id)initToFileAtPath: (NSString *)path append: (BOOL)shouldAppend;

  /// Returns an initialized NSOutputStream object that will write to memory.
  - (id)initToMemory;

  /// Writes the contents of buffer, up to a maximum of len bytes, to the receiver.
  - (NSInteger)write: (const uint8_t *)buffer maxLength: (NSUInteger)len;

@end
