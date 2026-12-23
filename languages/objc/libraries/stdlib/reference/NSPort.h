#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSPort`. Include `<Foundation/Foundation.h>`.
@interface NSPort : NSObject

  /// Basic constructor returns object capable of send and receive. By default, the port returned is an instance of [NSMessagePort] capable only of host-local communication. However, the NSPortIsMessagePort user default may be set to NO to change the behavior so that the returned value is an instance of the [NSSocketPort] class.
  + (NSPort*)port;

  /// NSMachPort compatibility method.
  + (NSPort*)portWithMachPort: (NSInteger)machPort;

  /// Adds to run loop as input source to be notified for input in given mode. This method is for use by subclasses.
  - (void)addConnection: (NSConnection*)aConnection toRunLoop: (NSRunLoop*)aLoop forMode: (NSString*)aMode;

  /// Returns the object that received messages will be passed off to.
  - (id)delegate;

  /// Basic initializer sets up object capable of send and receive. See +port for more details.
  - (id)init;

  /// NSMachPort compatibility method.
  - (id)initWithMachPort: (NSInteger)machPort;

  /// Mark port as invalid, deregister with listeners and cease further network operations. Subclasses should override and call super.
  - (void)invalidate;

  /// Returns whether port has been marked invalid.
  - (BOOL)isValid;

  /// NSMachPort compatibility.
  - (NSInteger)machPort;

  /// Removes from run loop as input source to be notified for input in given mode. This method is for use by subclasses.
  - (void)removeConnection: (NSConnection*)aConnection fromRunLoop: (NSRunLoop*)aLoop forMode: (NSString*)aMode;

  /// Returns amount of space used for header info at beginning of messages. Subclasses should override (this implementation returns 0).
  - (NSUInteger)reservedSpaceLength;

  /// Internal method for sending message, for use by subclasses.
  - (BOOL)sendBeforeDate: (NSDate*)when components: (NSMutableArray*)components from: (NSPort*)receivingPort reserved: (NSUInteger)length;

  /// Internal method for sending message, for use by subclasses.
  - (BOOL)sendBeforeDate: (NSDate*)when msgid: (NSInteger)msgid components: (NSMutableArray*)components from: (NSPort*)receivingPort reserved: (NSUInteger)length;

  /// Sets the object that received messages will be passed off to.
  - (void)setDelegate: (id)anObject;

@end
