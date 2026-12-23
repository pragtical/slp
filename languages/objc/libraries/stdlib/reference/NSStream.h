#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSStream`. Include `<Foundation/Foundation.h>`.
@interface NSStream : NSObject

  /// Creates and returns by reference an NSInputStream object and NSOutputStream object for a socket connection with the specified port on host.
  + (void)getStreamsToHost: (NSHost *)host port: (NSInteger)port inputStream: (NSInputStream **)inputStream outputStream: (NSOutputStream **)outputStream;

  /// Closes the receiver. Repeated calls to this method on the same stream are quietly ignored.
  - (void)close;

  /// Returns the receiver's delegate.
  - (id)delegate;

  /// Opens the receiving stream. Upon completion of the open operation, an NSStreamEventOpenCompleted event is sent to the recevier's delegate. Repeated calls to this method on the same stream are quietly ignored.
  - (void)open;

  /// Returns the receiver's property for the specified key.
  - (id)propertyForKey: (NSString *)key;

  /// Removes the receiver from the NSRunLoop specified by aRunLoop running in the mode. Attempts to remove the receiver from a run loop or a mode in which it has not been scheduled are quietly ignored.
  - (void)removeFromRunLoop: (NSRunLoop *)aRunLoop forMode: (NSString *)mode;

  /// Schedules the receiver on aRunLoop using the specified mode. You must not attempt to add a stream to more than one run loop, but you may call this method multiple times to add the receiver in different modes for the same run loop.
  - (void)scheduleInRunLoop: (NSRunLoop *)aRunLoop forMode: (NSString *)mode;

  /// Sets the receiver's delegate.
  - (void)setDelegate: (id)delegate;

  /// Sets the value of the property specified by key to property, returns YES if the key-value pair are accepted by the receiver.
  - (BOOL)setProperty: (id)property forKey: (NSString *)key;

  /// Returns an NSError object representing the stream error, or nil if no error has been encountered.
  - (NSError *)streamError;

  /// Returns the receiver's status.
  - (NSStreamStatus)streamStatus;

@end
