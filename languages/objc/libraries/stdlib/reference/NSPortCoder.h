#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSPortCoder`. Include `<Foundation/Foundation.h>`.
@interface NSPortCoder : NSCoder

  /// Create a new instance for communications over send and recv, and send an initial message through send as specified by comp.
  + (NSPortCoder*)portCoderWithReceivePort: (NSPort*)recv sendPort: (NSPort*)send components: (NSArray*)comp;

  /// Returns the NSConnection using this instance.
  - (NSConnection*)connection;

  /// Return port object previously encoded by this instance. Mainly for use by the ports themselves.
  - (NSPort*)decodePortObject;

  /// Processes and acts upon the initial message the receiver was initialized with..
  - (void)dispatch;

  /// Encodes aPort so it can be sent to the receiving side of the connection. Mainly for use by the ports themselves.
  - (void)encodePortObject: (NSPort*)aPort;

  /// Initialize a new instance for communications over send and recv, and send an initial message through send as specified by comp.
  - (id)initWithReceivePort: (NSPort*)recv sendPort: (NSPort*)send components: (NSArray*)comp;

  /// Returns YES if receiver is in the process of encoding objects by copying them (rather than substituting a proxy). This method is mainly needed internally and by subclasses.
  - (BOOL)isBycopy;

  /// Returns YES if receiver will substitute a proxy when encoding objects rather than by copying them. This method is mainly needed internally and by subclasses.
  - (BOOL)isByref;

@end
