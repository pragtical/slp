#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSNotification`. Include `<Foundation/Foundation.h>`.
@interface NSNotification : NSObject

  /// Creating a Notification Object
  + (NSNotification*)notificationWithName: (NSNotificationName)name object: (id)object;

  /// Create a new autoreleased notification.
  + (NSNotification*)notificationWithName: (NSNotificationName)name object: (id)object userInfo: (NSDictionary*)info;

  /// Querying a Notification Object
  - (NSNotificationName)name;

  /// Returns the notification object.
  - (id)object;

  /// Returns the notification user information.
  - (NSDictionary*)userInfo;

@end
