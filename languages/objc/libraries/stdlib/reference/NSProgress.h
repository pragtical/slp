#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSProgress`. Include `<Foundation/Foundation.h>`.
@interface NSProgress : NSObject

  /// Retrieve the first progress object that is on the thread-local current progress stack.
  + (NSProgress *)currentProgress;

  /// Creates a progress object for a total number of work units. This object will not be part of an existing progress tree. This object cannot implicitly become a child of the current progress, even if the current progress expects the next created progress object to be an implicit child.
  + (NSProgress *)discreteProgressWithTotalUnitCount: (int64_t)unitCount;

  /// Creates a progress object for a total number of work units. Note that this object may become an implicit child of the thread-local current progress object, if requested by the current progress object.
  + (NSProgress *)progressWithTotalUnitCount: (int64_t)unitCount;

  /// Creates a progress object for a total number of work units. This object is then added as a child to the parent with a pending number of units.
  + (NSProgress *)progressWithTotalUnitCount: (int64_t)unitCount parent: (NSProgress *)parent pendingUnitCount: (int64_t)portionOfParentTotalUnitCount;

  /// Adds the progress to the receiver as a child. The pending unit count is added to the receiver whenever the child progress finishes. Raises an NSInvalidArgumentException if the child already has a parent. The pending unit count should not exceed the receivers total unit count. However, this is not enforced in Apple's NSProgress implementation.
  - (void)addChild: (NSProgress *)child withPendingUnitCount: (int64_t)inUnitCount;

  /// Push the receiver to the thread-local current progress stack. The first object on the stack can be accessed with +[NSProgress currentProgress]. Upon initialisation of the next progress object, the newly created object becomes a child of receiver. Note that this only holds for the first object created. If the child progress completes, the pending unit count is added to the receiver. The pending unit count represents the portion of work to perform in relation to the total number of units of work, which is the value of the receivers totalUnitCount property. The pending units of work should be less than or equal to the total units of work of the receiver. Ensure that the total number is not exceeded. Calls to this method must be matched by -[NSProgress resignCurrent].
  - (void)becomeCurrentWithPendingUnitCount: (int64_t)unitCount;

  /// Cancels tracking by the receiver (so subsequent calls to -isCancelled will return YES), and also cancels unfinished children. If a cancellation handler is set, it is called asynchronously, even if the receiver was already cancelled.
  - (void)cancel;

  /// Returns the cancellation handler.
  - (GSProgressCancellationHandler)cancellationHandler;

  /// Returns the number of unit work already completed.
  - (int64_t)completedUnitCount;

  /// Provides a fraction of completed work, including work done by child progresses. Different from the completedUnitCount property, this property is continuously updated, tracking the progress of children as well.
  - (double)fractionCompleted;

  /// Instantiate a new progress object by optionally supplying a parent and user information dictionary. The parent progress must either be the current progress object of the current thread, or nil. With the current progress, the new progress becomes its implicit child if it expects one. With nil, it has no parent.
  - (instancetype)initWithParent: (NSProgress *)parent userInfo: (NSDictionary *)userInfo;

  /// Indicates whether the underlying work whose progress is being tracked can be cancelled. This has no effect on whether the receiver can be cancelled. By default, a progress instance assumes that the work is cancellable but not pausable.
  - (BOOL)isCancellable;

  /// Returns YES if the reciever has been cancelled.
  - (BOOL)isCancelled;

  /// Indicates whether the underlying work whose progress is being tracked can be paused. This has no effect on whether the receiver can be paused. By default, a progress instance is not pausable.
  - (BOOL)isPausable;

  /// Returns YES if the receiver has been paused and not resumed since.
  - (BOOL)isPaused;

  /// Returns the additional localized description string.
  - (NSString *)localizedAdditionalDescription;

  /// Returns the localized description string.
  - (NSString *)localizedDescription;

  /// Pauses the receiver (so subsequent calls to -isPaused will return YES), and also pauses unfinished children. If a pausing handler is set, it is called like the cancellation handler, even if the receiver was already paused.
  - (void)pause;

  /// Returns the pausing handler.
  - (GSProgressPausingHandler)pausingHandler;

  /// Makes the receiver the current progress with the pending unit count while performing the block, as -becomeCurrentWithPendingUnitCount: and -resignCurrent do.
  - (void)performAsCurrentWithPendingUnitCount: (int64_t)unitCount usingBlock: (GSProgressPendingUnitCountBlock)work;

  /// The progress discovery functionality is not implemented. This method will throw an exception.
  - (void)publish;

  /// Receiver resigns the role of the current progress. The receiver is popped from the thread-local current progress stack. If no child was created since the receiver became current, the pending unit count is added to the completed unit count. If the receiver is not the current progress, an exception will be thrown.
  - (void)resignCurrent;

  /// Resumes the receiver (so subsequent calls to -isPaused will return NO), and also resumes unfinished children. If a resuming handler is set, it is called like the cancellation handler, even if the receiver was not paused.
  - (void)resume;

  /// Returns the resuming handler.
  - (GSProgressResumingHandler)resumingHandler;

  /// Sets a cancellation handler that is called when the receiver gets cancelled. If the receiver is already cancelled, the handler is scheduled immediately.
  - (void)setCancellationHandler: (GSProgressCancellationHandler) handler;

  /// Updates the number of unit work already completed. Monotonicity of this count is not enforced.
  - (void)setCompletedUnitCount: (int64_t)unitCount;

  /// Like on macOS, the file related properties are stored in userInfo
  - (void)setEstimatedTimeRemaining: (NSNumber *)n;

  /// Sets the additional localized description string.
  - (void)setLocalizedAdditionalDescription: (NSString *)addDesc;

  /// Sets the localized description string.
  - (void)setLocalizedDescription: (NSString *)desc;

  /// Sets a pausing handler that is called when the receiver gets paused. If the receiver is already paused, the handler is scheduled immediately.
  - (void)setPausingHandler: (GSProgressPausingHandler) handler;

  /// Sets a resuming handler that is called when the receiver gets resumed.
  - (void)setResumingHandler: (GSProgressResumingHandler) handler;

  /// Sets the total nubmer of unit work to be tracked by the receiver.
  - (void)setTotalUnitCount: (int64_t)unitCount;

  /// Sets an object in the user info, or removes it if obj is nil.
  - (void)setUserInfoObject: (id)obj forKey: (NSProgressUserInfoKey)key;

  /// Returns the total number of unit work to be tracked by the receiver.
  - (int64_t)totalUnitCount;

  /// Returns the user info, which also reflects later changes. The file related properties and the estimated time remaining and throughput are stored in it. Copy it to read several entries while it may change.
  - (NSDictionary *)userInfo;

@end
