#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSNotificationCenter`. Include `<Foundation/Foundation.h>`.
@interface NSNotificationCenter : NSObject

  /// Returns the default notification center being used for this task (process). This is used for all notifications posted by the Base library unless otherwise noted.
  + (NSNotificationCenter*)defaultCenter;

  /// Registers observer to receive notifications with the name notificationName and/or containing object (one or both of these two must be non-nil; nil acts like a wildcard). When a notification of name name containing object is posted, observer receives a selector message with this notification as the argument. The notification center waits for the observer to finish processing the message, then informs the next registree matching the notification, and after all of this is done, control returns to the poster of the notification. Therefore the processing in the selector implementation should be short. The notification center does not retain observer or object. Therefore, you should always send removeObserver: or removeObserver:name:object: to the notification center before releasing these objects. While it is good practice to remove an observer before releasing it, currently on MacOS it is possible to remove an observer even after the object has been deallocated. This is not documented behavior from Apple and could change at any time. In the interests of compatibility, this behavior will also be supported here. NB. For MacOS-X compatibility, adding an observer multiple times will register it to receive multiple copies of any matching notification, however removing an observer will remove all of the multiple registrations.
  - (void)addObserver: (id)observer selector: (SEL)selector name: (NSString*)name object: (id)object;

  /// Returns a new observer added to the notification center, in order to observe the given notification name posted by an object or any object (if the object argument is nil). For the name and object arguments, the constraints and behavior described in -addObserver:selector:name:object: remain valid. For each notification received by the center, the observer will execute the notification block. If the queue is not nil, the notification block is wrapped in a NSOperation and scheduled in the queue, otherwise the block is executed immediately in the posting thread.
  - (id)addObserverForName: (NSString *)name object: (id)object queue: (NSOperationQueue *)queue usingBlock: (GSNotificationBlock)block;

  /// Posts notification to all the observers that match its NAME and OBJECT. The GNUstep implementation calls -postNotificationName:object:userInfo: to perform the actual posting.
  - (void)postNotification: (NSNotification*)notification;

  /// Creates and posts a notification using the -postNotificationName:object:userInfo: passing a nil user info argument.
  - (void)postNotificationName: (NSString*)name object: (id)object;

  /// The preferred method for posting a notification. For performance reasons, we don't wrap an exception handler round every message sent to an observer. This means that, if one observer raises an exception, later observers in the lists will not get the notification.
  - (void)postNotificationName: (NSString*)name object: (id)object userInfo: (NSDictionary*)info;

  /// Deregisters observer from all notifications. This should be called before the observer is deallocated.
  - (void)removeObserver: (id)observer;

  /// Deregisters observer for notifications matching name and/or object. If either or both is nil, they act like wildcards. The observer may still remain registered for other notifications; use -removeObserver: to remove it from all. If observer is nil, the effect is to remove all registrees for the specified notifications, unless both observer and name are nil, in which case nothing is done.
  - (void)removeObserver: (id)observer name: (NSString*)name object: (id)object;

@end
