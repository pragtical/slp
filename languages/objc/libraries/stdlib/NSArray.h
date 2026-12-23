#import <Foundation/Foundation.h>

/// An ordered, immutable collection of objects.
@interface NSArray

  /// Number of objects currently stored in the array.
  @property (readonly) NSUInteger count;

  /// Borrow an endpoint object. An empty array returns `nil`.
  @property (readonly) ObjectType firstObject;

  /// Borrow an endpoint object. An empty array returns `nil`.
  @property (readonly) ObjectType lastObject;

  /// Return the indexed object. The index must be less than `count` to avoid a range exception.
  - (ObjectType)objectAtIndex:(NSUInteger)index;

  /// Test whether any element is equal to the supplied object using `isEqual:`.
  - (BOOL)containsObject:(ObjectType)obj;

@end
