#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSProxy`. Include `<Foundation/Foundation.h>`.
@interface NSProxy

  /// Allocates and returns an NSProxy instance in the default zone.
  + (id)alloc;

  /// Allocates and returns an NSProxy instance in the specified zone z.
  + (id)allocWithZone: (NSZone*)z;

  /// Returns the receiver.
  + (id)autorelease;

  /// Returns the receiver.
  + (Class)class;

  /// Returns a string describing the receiver.
  + (NSString*)description;

  /// Returns NO ... the NSProxy class cannot be an instance of any class.
  + (BOOL)isKindOfClass: (Class)aClass;

  /// Returns YES if aClass is identical to the receiver, NO otherwise.
  + (BOOL)isMemberOfClass: (Class)aClass;

  /// A dummy method ...
  + (void)load;

  /// A dummy method to ensure that the class can safely be held in containers.
  + (oneway void)release;

  /// Returns YES if the receiver responds to aSelector, NO otherwise.
  + (BOOL)respondsToSelector: (SEL)aSelector;

  /// Returns the receiver.
  + (id)retain;

  /// Returns the maximum unsigned integer value.
  + (NSUInteger)retainCount;

  /// Adds the receiver to the current autorelease pool and returns self.
  - (id)autorelease;

  /// Returns the class of the receiver.
  - (Class)class;

  /// Calls the -forwardInvocation: method to determine if the 'real' object referred to by the proxy conforms to aProtocol. Returns the result. NB. The default operation of -forwardInvocation: is to raise an exception.
  - (BOOL)conformsToProtocol: (Protocol*)aProtocol;

  /// Frees the memory used by the receiver.
  - (void)dealloc;

  /// Returns a text description of the receiver.
  - (NSString*)description;

  /// Raises an NSInvalidArgumentException .
  - (void)forwardInvocation: (NSInvocation*)anInvocation;

  /// Returns the address of the receiver ... so it can be stored in a dictionary.
  - (NSUInteger)hash;

  /// Initialises the receiver and returns the resulting instance.
  - (id)init;

  /// Tests for pointer equality with anObject.
  - (BOOL)isEqual: (id)anObject;

  /// Calls the -forwardInvocation: method to determine if the 'real' object referred to by the proxy is an instance of the specified class. Returns the result. NB. The default operation of -forwardInvocation: is to raise an exception.
  - (BOOL)isKindOfClass: (Class)aClass;

  /// Calls the -forwardInvocation: method to determine if the 'real' object referred to by the proxy is an instance of the specified class. Returns the result. NB. The default operation of -forwardInvocation: is to raise an exception.
  - (BOOL)isMemberOfClass: (Class)aClass;

  /// Returns YES.
  - (BOOL)isProxy;

  /// If we respond to the method directly, create and return a method signature. Otherwise raise an exception.
  - (NSMethodSignature*)methodSignatureForSelector: (SEL)aSelector;

  /// Decrement the retain count for the receiver ... deallocate if it would become negative.
  - (oneway void)release;

  /// If we respond to the method directly, return YES, otherwise forward this request to the object we are acting as a proxy for.
  - (BOOL)respondsToSelector: (SEL)aSelector;

  /// Increment the retain count for the receiver.
  - (id)retain;

  /// Return the retain count for the receiver.
  - (NSUInteger)retainCount;

  /// Returns the receiver.
  - (id)self;

  /// Returns the superclass of the receiver's class.
  - (Class)superclass;

  /// Returns the zone in which the receiver was allocated.
  - (NSZone*)zone;

@end
