#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUndoManager`. Include `<Foundation/Foundation.h>`.
@interface NSUndoManager : NSObject

  /// Starts a new grouping of undo actions which can be atomically undone by an [-undo] invocation. This method posts an NSUndoManagerDidOpenUndoGroupNotification upon creating the grouping. It first posts an NSUndoManagerCheckpointNotification unless an undo is currently in progress. The order of these notifications is undefined, but the GNUstep implementation currently mimics the observed order in MacOS X 10.5
  - (void)beginUndoGrouping;

  /// Returns whether the receiver can service redo requests and posts a NSUndoManagerCheckpointNotification.
  - (BOOL)canRedo;

  /// Returns whether the receiver has any action groupings on the stack to undo. It does not imply, that the receiver is currently in a state to service an undo request. Make sure [-endUndoGrouping] is invoked before requesting either an [-undo] or an [-undoNestedGroup].
  - (BOOL)canUndo;

  /// Disables the registration of operations with with either [-registerUndoWithTarget:selector:object:] or [-forwardInvocation:]. This method may be called multiple times. Each will need to be paired to a call of [-enableUndoRegistration] before registration is actually reenabled.
  - (void)disableUndoRegistration;

  /// Matches previous calls of to [-disableUndoRegistration]. Only call this method to that end. Once all are matched, the registration of [-registerUndoWithTarget:selector:object:] and [-forwardInvocation:] are reenabled. If this method is called without a matching -disableUndoRegistration, it will raise an NSInternalInconsistencyException.
  - (void)enableUndoRegistration;

  /// Matches previous calls of to [-beginUndoGrouping] and puts the group on the undo stack. This method posts an NSUndoManagerCheckpointNotification and a NSUndoManagerWillCloseUndoGroupNotification. If there was no matching call to -beginUndoGrouping, this method will raise an NSInternalInconsistencyException.
  - (void)endUndoGrouping;

  /// Registers the invocation with the current undo grouping. This method is part of the NSInvocation-based undo registration as opposed to the simpler [-registerUndoWithTarget:selector:object:] technique. You generally never invoke this method directly. Instead invoke [-prepareWithInvocationTarget:] with the target of the undo action and then invoke the targets method to undo the action on the return value of -prepareWithInvocationTarget: which actually is the undo manager. The runtime will then fallback to -forwardInvocation: to do the actual registration of the invocation. The invocation will added to the current grouping. If the registrations have been disabled through [-disableUndoRegistration], this method does nothing. Unless the receiver implicitly groups operations by event, the this method must have been preceded with a [-beginUndoGrouping] message. Otherwise it will raise an NSInternalInconsistencyException. Unless this method is invoked as part of a [-undo] or [-undoNestedGroup] processing, the redo stack is cleared. If the receiver [-groupsByEvent] and this is the first call to this method since the last run loop processing, this method sets up the receiver to process the [-endUndoGrouping] at the end of the event loop.
  - (void)forwardInvocation: (NSInvocation*)anInvocation;

  /// Returns the current number of groupings. These are the current groupings which can be nested, not the number of of groups on either the undo or redo stack.
  - (NSInteger)groupingLevel;

  /// Returns whether the receiver currently groups undo operations by events. When it does, so it implicitly invokes [-beginUndoGrouping] upon registration of undo operations and registers an internal call to insure the invocation of [-endUndoGrouping] at the end of the run loop.
  - (BOOL)groupsByEvent;

  /// Returns whether the receiver is currently processing a redo.
  - (BOOL)isRedoing;

  /// Returns whether the receiver will currently register undo operations.
  - (BOOL)isUndoRegistrationEnabled;

  /// Returns whether the receiver is currently processing an undo.
  - (BOOL)isUndoing;

  /// Returns the maximum number of undo groupings the receiver will maintain. The default value is 0 meaning the number is only limited by memory availability.
  - (NSUInteger)levelsOfUndo;

  /// Prepares the receiver to registers an invocation-based undo operation. This method is part of the NSInvocation-based undo registration as opposed to the simpler [-registerUndoWithTarget:selector:object:] technique. You invoke this method with the target of the undo action and then invoke the targets method to undo the action on the return value of this invocation which actually is the undo manager. The runtime will then fallback to [-forwardInvocation:] to do the actual registration of the invocation.
  - (id)prepareWithInvocationTarget: (id)target;

  /// Performs a redo of previous undo request by taking the top grouping from the redo stack and invoking them. This method posts an NSUndoManagerCheckpointNotification notification to allow the client to process any pending changes before proceeding. If there are groupings on the redo stack, the top object is popped off the stack and invoked within a nested [-beginUndoGrouping]/[-endUndoGrouping]. During this processing, the operations registered for undo are recorded on the undo stack again.
  - (void)redo;

  /// If the receiver can perform a redo, this method returns the action name previously associated with the top grouping with [-setActionName:]. This name should identify the action to be redone. If there are no items on the redo stack this method returns nil. If no action name has been set, this method returns an empty string.
  - (NSString*)redoActionName;

  /// Returns the full localized title of the actions to be displayed as a menu item. This method first invokes [-redoActionName] and passes it to [-redoMenuTitleForUndoActionName:] and returns the result.
  - (NSString*)redoMenuItemTitle;

  /// Returns the localized title of the actions to be displayed as a menu item identified by actionName, by appending a localized command string like @"Redo <localized(actionName)>".
  - (NSString*)redoMenuTitleForUndoActionName: (NSString*)actionName;

  /// Registers an undo operation. This method is the simple target-action-based undo registration as opposed to the sophisticated [-forwardInvocation:] mechanism. You invoke this method with the target of the undo action providing the selector which can perform the undo with the provided object. The object is often a dictionary of the identifying the attribute and their values before the change. The object will be retained. The invocation will added to the current grouping. If the registrations have been disabled through [-disableUndoRegistration], this method does nothing. Unless the receiver implicitly groups operations by event, the this method must have been preceded with a [-beginUndoGrouping] message. Otherwise it will raise an NSInternalInconsistencyException. Unless this method is invoked as part of a [-undo] or [-undoNestedGroup] processing, the redo stack is cleared. If the receiver [-groupsByEvent] and this is the first call to this method since the last run loop processing, this method sets up the receiver to process the [-endUndoGrouping] at the end of the event loop.
  - (void)registerUndoWithTarget: (id)target selector: (SEL)aSelector object: (id)anObject;

  /// Removes all grouping stored in the receiver. This clears the both the undo and the redo stacks. This method is if the sole client of the undo manager will be unable to service any undo or redo events. The client can call this method in its -dealloc method, unless the undo manager has several clients, in which case [-removeAllActionsWithTarget:] is more appropriate.
  - (void)removeAllActions;

  /// Removes all actions recorded for the given target. This method is is useful when a client of the undo manager will be unable to service any undo or redo events. Clients should call this method in their dealloc method, unless they are the sole client of the undo manager in which case [-removeAllActions] is more appropriate.
  - (void)removeAllActionsWithTarget: (id)target;

  /// Returns the run loop modes in which the receiver registers the [-endUndoGrouping] processing when it [-groupsByEvent].
  - (NSArray*)runLoopModes;

  /// Sets the name associated with the actions of the current group. Typically you can call this method while registering the actions for the current group. This name will be used to determine the name in the [-undoMenuTitleForUndoActionName:] and [-redoMenuTitleForUndoActionName:] names typically displayed in the menu.
  - (void)setActionName: (NSString*)name;

  /// Sets whether the receiver should implicitly call [-beginUndoGrouping] when necessary and register a call to invoke [-endUndoGrouping] at the end of the current event loop. The grouping is turned on by default.
  - (void)setGroupsByEvent: (BOOL)flag;

  /// Sets the maximum number of groups in either the undo or redo stack. Use this method to limit memory usage if you either expect very many actions to be recorded or the recorded objects require a lot of memory. When set to 0 the stack size is limited by the range of a unsigned int, available memory.
  - (void)setLevelsOfUndo: (NSUInteger)num;

  /// Sets the modes in which the receiver registers the calls with the current run loop to invoke [-endUndoGrouping] when it [-groupsByEvent]. This method first cancels any pending registrations in the old modes and registers the invocation in the new modes.
  - (void)setRunLoopModes: (NSArray*)newModes;

  /// This method performs an undo by invoking [-undoNestedGroup]. If current group of the receiver is the top group this method first calls [-endUndoGrouping]. This method may only be called on the top level group, otherwise it will raise an NSInternalInconsistencyException.
  - (void)undo;

  /// If the receiver can perform an undo, this method returns the action name previously associated with the top grouping with [-setActionName:]. This name should identify the action to be undone. If there are no items on the undo stack this method returns nil. If no action name has been set, this method returns an empty string.
  - (NSString*)undoActionName;

  /// Returns the full localized title of the actions to be displayed as a menu item. This method first invokes [-undoActionName] and passes it to [-undoMenuTitleForUndoActionName:] and returns the result.
  - (NSString*)undoMenuItemTitle;

  /// Returns the localized title of the actions to be displayed as a menu item identified by actionName, by appending a localized command string like @"Undo <localized(actionName)>".
  - (NSString*)undoMenuTitleForUndoActionName: (NSString*)actionName;

  /// Performs an undo by taking the top grouping from the undo stack and invoking them. This method posts an NSUndoManagerCheckpointNotification notification to allow the client to process any pending changes before proceeding. If there are groupings on the undo stack, the top object is popped off the stack and invoked within a nested beginUndoGrouping/endUndoGrouping. During this processing, the undo operations registered for undo are recorded on the redo stack.
  - (void)undoNestedGroup;

@end
