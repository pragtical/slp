#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSPipe`. Include `<Foundation/Foundation.h>`.
@interface NSPipe : NSObject

  /// Returns a newly allocated and initialized NSPipe object that has been sent an autorelease message.
  + (id)pipe;

  /// Returns the file handle for reading from the pipe.
  - (NSFileHandle*)fileHandleForReading;

  /// Returns the file handle for writing to the pipe.
  - (NSFileHandle*)fileHandleForWriting;

@end
