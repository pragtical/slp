#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSInvocation`. Include `<Foundation/Foundation.h>`.
@interface NSInvocation : NSObject

  /// Internal use.
  + (id)_newProxyForInvocation: (id)target;

  /// Creating instances.
  + (NSInvocation*)invocationWithMethodSignature: (NSMethodSignature*)_signature;

  /// Managing arguments.
  - (BOOL)argumentsRetained;

  /// Accessing message elements.
  - (void)getArgument: (void*)buffer atIndex: (NSInteger)index;

  /// Copies the invocations return value to the location pointed to by buffer if a return value has been set (see the -setReturnValue: method). If there isn't a return value then this method raises an exception.
  - (void)getReturnValue: (void*)buffer;

  /// Initialised an invocation instance which can be used to send messages to a target object using aSignature. You must set the target and selector (using -setTarget: and -setSelector:) before you attempt to use the invocation. Raises an NSInvalidArgumentException if aSignature is nil.
  - (id)initWithMethodSignature: (NSMethodSignature*)aSignature;

  /// Dispatching an Invocation.
  - (void)invoke;

  /// Sends the message encapsulated in the invocation to anObject.
  - (void)invokeWithTarget: (id)anObject;

  /// Getting the method signature.
  - (NSMethodSignature*)methodSignature;

  /// Instructs the invocation to retain its object arguments (including the target). The default is not to retain them.
  - (void)retainArguments;

  /// Similar to -[NSInvocation retainArguments], but allows the sender to explicitly control whether the target is retained as well. Retaining the target is sometimes not desirable (such as in NSUndoManager), as retain loops could result.
  - (void)retainArgumentsIncludingTarget: (BOOL)retainTargetFlag;

  /// Returns the selector of the invocation (the argument at index 1)
  - (SEL)selector;

  /// Returns the status of the flag set by -setSendsToSuper:
  - (BOOL)sendsToSuper;

  /// Sets the argument identified by index from the memory location specified by the buffer argument. Using an index of 0 is equivalent to calling -setTarget: and using an argument of 1 is equivalent to -setSelector: Proper arguments start at index 2. NB. Unlike -setTarget: and -setSelector: the value of buffer must be a pointer to the argument to be set in the invocation. If -retainArguments was called, then any object argument set in the receiver is retained by it.
  - (void)setArgument: (void*)buffer atIndex: (NSInteger)index;

  /// Sets the return value of the invocation to the item that buffer points to.
  - (void)setReturnValue: (void*)buffer;

  /// Sets the selector for the invocation.
  - (void)setSelector: (SEL)aSelector;

  /// Sets the flag to tell the invocation that it should actually invoke a method in the superclass of the target rather than the method of the target itself. This extension permits an invocation to act like a regular method call sent to super in the method of a class.
  - (void)setSendsToSuper: (BOOL)flag;

  /// Sets the target object for the invocation. If -retainArguments was called, then the target is retained.
  - (void)setTarget: (id)anObject;

  /// Returns the target object of the invocation.
  - (id)target;

  /// Returns YES if target has been retained yet, NO otherwise.
  - (BOOL)targetRetained;

@end
