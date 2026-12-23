#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSSortDescriptor`. Include `<Foundation/Foundation.h>`.
@interface NSSortDescriptor : NSObject

  /// Returns an autoreleased sort descriptor for comparisons using the 'compare:' selector and the specified key and ordering. See also -initWithKey:ascending:.
  + (id)sortDescriptorWithKey: (NSString*)aKey ascending: (BOOL)ascending;

  /// Returns an autoreleased sort descriptor initialized to perform comparisons in the specified order using the comparator to compare the property aKey of each object. See also -initWithKey:ascending:selector:.
  + (id)sortDescriptorWithKey: (NSString*)key ascending: (BOOL)ascending comparator: (NSComparator)cmptr;

  /// Returns an autoreleased sort descriptor initialized to perform comparisons in the specified order using aSelector to compare the property aKey of each object. See also -initWithKey:ascending:selector:.
  + (id)sortDescriptorWithKey: (NSString*)aKey ascending: (BOOL)ascending selector: (SEL)aSelector;

  /// Returns a flag indicating whether the sort descriptor sorts objects in ascending order (YES) or descending order (NO).
  - (BOOL)ascending;

  /// Returns the result of comparing object1 to object2 using the property whose key is defined in the receiver and using the selector of the receiver. If the receiver performs a descending order sort, the result of this comparison is the opposite of that prroduced by applying the selector.
  - (NSComparisonResult)compareObject: (id)object1 toObject: (id)object2;

  /// Initialises the receiver for comparisons using the 'compare:' selector and the specified key and ordering.
  - (id)initWithKey: (NSString *)key ascending: (BOOL)ascending;

  /// Initialises the receiver to perform comparisons in the specified order using the comparator to compare the property key of each object.
  - (id)initWithKey: (NSString *)key ascending: (BOOL)ascending comparator: (NSComparator)cmptr;

  /// Initialises the receiver to perform comparisons in the specified order using selector to compare the property key of each object.
  - (id)initWithKey: (NSString *)key ascending: (BOOL)ascending selector: (SEL)selector;

  /// Returns the key used to obtain the property on which comparisons are based.
  - (NSString *)key;

  /// Returns a copy of the receiver which compares and sorts in reversed order.
  - (id)reversedSortDescriptor;

  /// Returns the selector used to compare the properties of objects.
  - (SEL)selector;

@end
