#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSPointerArray`. Include `<Foundation/Foundation.h>`.
@interface NSPointerArray : NSObject

  /// Allocate an instance, initialise using initWithOptions: and return it autoreleased.
  + (instancetype)pointerArrayWithOptions: (NSPointerFunctionsOptions)options;

  /// Allocate an instance, initialise using initWithPointerFunctions: and return it autoreleased.
  + (instancetype)pointerArrayWithPointerFunctions: (NSPointerFunctions *)functions;

  /// Returns a new pointer array for storing strong (retained) references to objects.
  + (instancetype)strongObjectsPointerArray;

  /// Returns a new pointer array for storing weak references to objects.
  + (instancetype)weakObjectsPointerArray;

  /// Adds an item at the end of the array.
  - (void)addPointer: (void*)pointer;

  /// Returns an array containing all the non-nil objects from the receiver.
  - (NSArray*)allObjects;

  /// Removes all nil/zero items from the array.
  - (void)compact;

  /// Returns the number of items in the array.
  - (NSUInteger)count;

  /// Initialises the receiver with the specified options.
  - (id)initWithOptions: (NSPointerFunctionsOptions)options;

  /// Initialises the receiver using the supplied object.
  - (id)initWithPointerFunctions: (NSPointerFunctions*)functions;

  /// Inserts an item at the specified index causing all higher indexed items to be adjusted upwards. WARNING ... the Apple documented (and implemented in MacOS-X 10.5) behavior is to raise an exception if index is the same as the count of items in the array. This is insane ... for arrays, data and strings you can insert at the end of an object to append to it, so the behavior of this class in MacOS is inconsistent and must be considered buggy.
  - (void)insertPointer: (void*)pointer atIndex: (NSUInteger)index;

  /// Returns the item at the given index or raises an exception if index is out of range.
  - (void*)pointerAtIndex: (NSUInteger)index;

  /// Returns an autorelease NSPointerFunctions instance giving the functions in use by the receiver.
  - (NSPointerFunctions*)pointerFunctions;

  /// Removes the item at the specified index, adjusting the positions of all higher indexed items.
  - (void)removePointerAtIndex: (NSUInteger)index;

  /// Replaces the item at the specified index. The index must be less than the current count or an exception is raised.
  - (void)replacePointerAtIndex: (NSUInteger)index withPointer: (void*)item;

  /// Sets the number of items in the receiver. Adds nil/zero items to pad the end of the array, or removes extraneous items from the end.
  - (void)setCount: (NSUInteger)count;

@end
