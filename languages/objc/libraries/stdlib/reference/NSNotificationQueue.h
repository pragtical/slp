#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSNotificationQueue`. Include `<Foundation/Foundation.h>`.
@interface NSNotificationQueue : NSObject

  /// Creating Notification Queues
  + (NSNotificationQueue*)defaultQueue;

  /// Inserting and Removing Notifications From a Queue
  - (void)dequeueNotificationsMatching: (NSNotification*)notification coalesceMask: (NSUInteger)coalesceMask;

  /// Sets notification to be posted to notification center at time dependent on postingStyle, which may be either NSPostNow (synchronous post), NSPostASAP (post soon), or NSPostWhenIdle (post when runloop is idle).
  - (void)enqueueNotification: (NSNotification*)notification postingStyle: (NSPostingStyle)postingStyle;

  /// Sets notification to be posted to notification center at time dependent on postingStyle, which may be either NSPostNow (synchronous post), NSPostASAP (post soon), or NSPostWhenIdle (post when runloop is idle). coalesceMask determines whether this notification should be considered same as other ones already on the queue, in which case they are removed through a call to -dequeueNotificationsMatching:coalesceMask: . The modes argument determines which [NSRunLoop] mode notification may be posted in (nil means NSDefaultRunLoopMode).
  - (void)enqueueNotification: (NSNotification*)notification postingStyle: (NSPostingStyle)postingStyle coalesceMask: (NSUInteger)coalesceMask forModes: (NSArray*)modes;

  /// Initialize a new instance to post notifications to the given notificationCenter (instead of the default).
  - (id)initWithNotificationCenter: (NSNotificationCenter*)notificationCenter;

@end
