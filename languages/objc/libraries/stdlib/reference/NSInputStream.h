#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSInputStream`. Include `<Foundation/Foundation.h>`.
@interface NSInputStream : NSStream

  /// Creates and returns an initialized NSInputStream object for reading from data.
  + (id)inputStreamWithData: (NSData *)data;

  /// Creates and returns an initialized NSInputStream object that reads data from the file at the specified path.
  + (id)inputStreamWithFileAtPath: (NSString *)path;

  /// Creates and returns an initialized NSInputStream object that reads data from the specified URL.
  + (id)inputStreamWithURL: (NSURL *)url;

  /// Returns a pointer to the read buffer in buffer and, by reference, the number of bytes available in len.
  - (BOOL)getBuffer: (uint8_t **)buffer length: (NSUInteger *)len;

  /// Returns YES if the receiver has bytes available to read. The receiver may also return YES if a read must be attempted in order to determine the availability of bytes.
  - (BOOL)hasBytesAvailable;

  /// Returns an initialized NSInputStream object for reading from data.
  - (id)initWithData: (NSData *)data;

  /// Returns an initialized NSInputStream object for reading from the file at the specified path.
  - (id)initWithFileAtPath: (NSString *)path;

  /// Returns an initialized NSInputStream object for reading from the specified URL.
  - (id)initWithURL: (NSURL *)url;

  /// Reads up to len bytes into buffer, returning the actual number of bytes read.
  - (NSInteger)read: (uint8_t *)buffer maxLength: (NSUInteger)len;

@end
