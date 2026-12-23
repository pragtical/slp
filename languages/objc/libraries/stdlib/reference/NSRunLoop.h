#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSRunLoop`. Include `<Foundation/Foundation.h>`.
@interface NSRunLoop : NSObject

  /// Returns the run loop instance for the current thread.
  + (NSRunLoop*)currentRunLoop;

  /// Returns the run loop instance of the main thread.
  + (NSRunLoop*)mainRunLoop;

  /// Listen for events from input sources. If limit_date is nil or in the past, then don't wait; just fire timers, poll inputs and return, otherwise block (firing timers when they are due) until input is available or until the earliest limit date has passed (whichever comes first). If the supplied mode is nil, uses NSDefaultRunLoopMode. If there are no input sources or timers in the mode, returns immediately.
  - (void)acceptInputForMode: (NSString*)mode beforeDate: (NSDate*)limit_date;

  /// Adds the specified mode to the set of common modes. NB. For Apple compatibility, use CFRunLoopAddCommonMode() (see below). May raise an exception if given a bad mode value or adding too many modes. The gnustep implementation permits 63 modes in a loop, including NSDefaultRunLoopMode (which is always available in a loop as one of the common modes).
  - (void)addCommonMode: (NSString*)aMode;

  /// Adds a watcher to the receiver ... the watcher is used to monitor events of the specified type which are associted with the event handle data and it operates in the specified run loop modes. The watcher is not retained, but remains in place until a corresponding call to -removeEvent:type:forMode:all: is made. If is the watchers responsibility to ensure that it is removed from the run loop safely.
  - (void)addEvent: (void*)data type: (RunLoopEventType)type watcher: (id<RunLoopEvents>)watcher forMode: (NSString*)mode;

  /// Adds port to be monitored in given mode.
  - (void)addPort: (NSPort*)port forMode: (NSString*)mode;

  /// Adds a timer to the loop in the specified mode. Timers are removed automatically when they are invalid.
  - (void)addTimer: (NSTimer*)timer forMode: (NSString*)mode;

  /// Returns all the modes in the run loop. NB. For Apple compatibility, use CFRunLoopCopyAllModes() (see below).
  - (NSArray*)allModes;

  /// Cancels any perform operations set up for the specified target in the receiver, but only if the value of aSelector and argument with which the performs were set up match those supplied. Matching of the argument may be either by pointer equality or by use of the [NSObject-isEqual:] method.
  - (void)cancelPerformSelector: (SEL)aSelector target: (id)target argument: (id)argument;

  /// Cancels any perform operations set up for the specified target in the receiver.
  - (void)cancelPerformSelectorsWithTarget: (id)target;

  /// Configure event processing for acting as a server process for distributed objects. (In the current implementation this is a no-op.)
  - (void)configureAsServer;

  /// Returns the current mode of this runloop. If the runloop is not running then this method returns nil.
  - (NSString*)currentMode;

  /// Method to get a value to pass to CFRunLoopAddCommonMode()
  - (CFRunLoopRef)getCFRunLoop;

  /// Returns YES if the loop is waiting for I/O
  - (BOOL)isWaiting;

  /// Fires timers whose fire date has passed, and checks timers and limit dates for input sources, determining the earliest time that any future timeout becomes due. Returns that date/time. Returns distant future if the loop contains no timers, just input sources without timeouts. Returns nil if the loop contains neither timers nor input sources.
  - (NSDate*)limitDateForMode: (NSString*)mode;

  /// Sets up sending of aSelector to target with argument. The selector is sent before the next runloop iteration (unless cancelled before then) in any of the specified modes. The target and argument objects are retained. The order value is used to determine the order in which messages are sent if multiple messages have been set up. Messages with a lower order value are sent first. If the modes array is empty, this method has no effect.
  - (void)performSelector: (SEL)aSelector target: (id)target argument: (id)argument order: (NSUInteger)order modes: (NSArray*)modes;

  /// Removes a watcher from the receiver ... the watcher must have been previously added using -addEvent:type:watcher:forMode: This method mirrors exactly one addition of a watcher unless removeAll is YES, in which case it removes all additions of watchers matching the other paramters.
  - (void)removeEvent: (void*)data type: (RunLoopEventType)type forMode: (NSString*)mode all: (BOOL)removeAll;

  /// Removes port to be monitored from given mode. Ports are also removed if they are detected to be invalid.
  - (void)removePort: (NSPort*)port forMode: (NSString*)mode;

  /// Runs the loop in NSDefaultRunLoopMode by repeated calls to -runMode:beforeDate: while there are still input sources. Exits when no more input sources remain or when explicitly stopped.
  - (void)run;

  /// Calls -limitDateForMode: to determine if a timeout occurs before the specified date, then calls -acceptInputForMode:beforeDate: to run the loop once. The specified date may be nil ... in which case the loop runs until the limit date of the first input or timeout. If the specified date is in the past, this runs the loop once only, to handle any events already available. If there are no input sources or timers in mode, this method returns NO without blocking the loop (irrespective of the supplied date argument), otherwise returns YES.
  - (BOOL)runMode: (NSString*)mode beforeDate: (NSDate*)date;

  /// Runs the loop in NSDefaultRunLoopMode by repeated calls to -runMode:beforeDate: while there are still input sources. Exits when no more input sources remain, or date is reached, or the loop is stopped, whichever occurs first.
  - (void)runUntilDate: (NSDate*)date;

  /// Tells a repeating loop (-run or -runUntilDate:) to stop after the current iteration completes.
  - (void)stop;

  /// Wakes a blocked loop.
  - (void)wake;

@end
