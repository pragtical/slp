#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDistributedNotificationCenter`. Include `<Foundation/Foundation.h>`.
@interface NSDistributedNotificationCenter : NSNotificationCenter

  /// Returns the default notification center ... a shared notification center for the local host. This is simply a convenience method equivalent to calling +notificationCenterForType: with NSLocalNotificationCenterType as its argument.
  + (id)defaultCenter;

  /// Returns a notification center of the specified type. The NSLocalNotificationCenterType provides a shared access to a notification center used by processes on the local host which belong to the current user. The GSPublicNotificationCenterType provides a shared access to a notification center used by processes on the local host belonging to any user. The GSNetworkNotificationCenterType provides a shared access to a notification center used by processes on the local network. MacOS-X supports only NSLocalNotificationCenterType .
  + (NSDistributedNotificationCenter*)notificationCenterForType: (NSString*)type;

  /// Adds an observer to the receiver. Calls -addObserver:selector:name:object:suspensionBehavior: with NSNotificationSuspensionBehaviorCoalesce .
  - (void)addObserver: (id)anObserver selector: (SEL)aSelector name: (NSString*)notificationName object: (NSString*)anObject;

  /// Adds an observer to the receiver. When a notification matching notificationName and anObject is sent to the center, the object anObserver is sent the message aSelector with the notification info dictionary as its argument. The suspensionBehavior governs how the center deals with notifications when the process to which the notification should be delivered is suspended: NSNotificationSuspensionBehaviorDrop Discards the notification if the observing process is suspended. NSNotificationSuspensionBehaviorCoalesce Discards previously queued notifications when the observing process is suspended, leaving only the last notification posted in the queue. Delivers this single notification when the process becomes unsuspended. NSNotificationSuspensionBehaviorHold Queues notifications when the observing process is suspended, delivering all the queued notifications when the process becomes unsuspended again. NSNotificationSuspensionBehaviorDeliverImmediately Deliver the notification immediately, even if the destination process is suspended.
  - (void)addObserver: (id)anObserver selector: (SEL)aSelector name: (NSString*)notificationName object: (NSString*)anObject suspensionBehavior: (NSNotificationSuspensionBehavior)suspensionBehavior;

  /// Posts the notification to the center using postNotificationName:object:userInfo:deliverImmediately: with the delivery flag set to NO.
  - (void)postNotification: (NSNotification*)notification;

  /// Posts the notificationName and anObject to the center using postNotificationName:object:userInfo:deliverImmediately: with the user info set to nil and the delivery flag set to NO.
  - (void)postNotificationName: (NSString*)notificationName object: (NSString*)anObject;

  /// Posts the notificationName, anObject and userInfo to the center using postNotificationName:object:userInfo:deliverImmediately: with the delivery flag set to NO.
  - (void)postNotificationName: (NSString*)notificationName object: (NSString*)anObject userInfo: (NSDictionary*)userInfo;

  /// The primitive notification posting method ... The userInfo dictionary may contain only property-list objects. The deliverImmediately flag specifies whether the suspension state of the receiving process is to be ignored.
  - (void)postNotificationName: (NSString*)notificationName object: (NSString*)anObject userInfo: (NSDictionary*)userInfo deliverImmediately: (BOOL)deliverImmediately;

  /// Removes the observer from the center.
  - (void)removeObserver: (id)anObserver name: (NSString*)notificationName object: (NSString*)anObject;

  /// Sets the suspension state of the receiver ... if the receiver is suspended, it won't handle notification until it is unsuspended again, unless the notifications are posted to be delivered immediately.
  - (void)setSuspended: (BOOL)flag;

  /// Returns the current suspension state of the receiver.
  - (BOOL)suspended;

@end
