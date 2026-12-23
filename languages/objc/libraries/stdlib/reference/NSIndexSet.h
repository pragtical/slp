#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSIndexSet`. Include `<Foundation/Foundation.h>`.
@interface NSIndexSet : NSObject

  /// Return an empty set.
  + (id)indexSet;

  /// Return a set containing the single value anIndex, or returns nil if anIndex is NSNotFound.
  + (id)indexSetWithIndex: (NSUInteger)anIndex;

  /// Return a set containing all the values in aRange, or returns nil if aRange contains NSNotFound.
  + (id)indexSetWithIndexesInRange: (NSRange)aRange;

  /// Returns YES if the receiver contains anIndex, NO otherwise.
  - (BOOL)containsIndex: (NSUInteger)anIndex;

  /// Returns YES if the receiver contains all the index values present in aSet, NO otherwise.
  - (BOOL)containsIndexes: (NSIndexSet*)aSet;

  /// Returns YES if the receiver contains all the index values present in aRange, NO otherwise.
  - (BOOL)containsIndexesInRange: (NSRange)aRange;

  /// Returns the number of index values present in the receiver.
  - (NSUInteger)count;

  /// Not implemented Returns the number of indexes set within the specified range.
  - (NSUInteger)countOfIndexesInRange: (NSRange)range;

  /// Enumerate all indices in the set by applying a block to them.
  - (void)enumerateIndexesUsingBlock: (GSIndexSetEnumerationBlock)aBlock;

  /// Returns the first index value in the receiver or NSNotFound if the receiver is empty.
  - (NSUInteger)firstIndex;

  /// Copies index values into aBuffer until there are no index values left or aBuffer is full (assuming that the size of aBuffer is given by aCount). Only copies index values present in aRange and copies them in order. Returns the number of index values placed in aBuffer. Modifies aRange to start after the last index value copied. If aRange is a null pointer, this method attempts to get all index values from the set (and of course no range can be returned in it).
  - (NSUInteger)getIndexes: (NSUInteger*)aBuffer maxCount: (NSUInteger)aCount inIndexRange: (NSRangePointer)aRange;

  /// Return the first index value in the receiver which is greater than anIndex.
  - (NSUInteger)indexGreaterThanIndex: (NSUInteger)anIndex;

  /// Return the first index value in the receiver which is greater than or equal to anIndex.
  - (NSUInteger)indexGreaterThanOrEqualToIndex: (NSUInteger)anIndex;

  /// Returns the first index in the receiver that lies within range and for which the predicate returns YES, or NSNotFound if there is none.
  - (NSUInteger)indexInRange: (NSRange)range options: (NSEnumerationOptions)opts passingTest: (GSIndexSetPredicateBlock)predicate;

  /// Return the first index value in the receiver which is less than anIndex.
  - (NSUInteger)indexLessThanIndex: (NSUInteger)anIndex;

  /// Return the first index value in the receiver which is less than or equal to anIndex.
  - (NSUInteger)indexLessThanOrEqualToIndex: (NSUInteger)anIndex;

  /// Returns the first index in the receiver for which the predicate returns YES, or NSNotFound if there is none. Setting the BOOL pointed to by the predicate's second argument to YES stops the search.
  - (NSUInteger)indexPassingTest: (GSIndexSetPredicateBlock)predicate;

  /// Returns the first index in the receiver for which the predicate returns YES, or NSNotFound if there is none. With NSEnumerationReverse the search starts at the last index. With NSEnumerationConcurrent the predicate may be called concurrently, and the result is the first (or last) passing index among those tested.
  - (NSUInteger)indexWithOptions: (NSEnumerationOptions)opts passingTest: (GSIndexSetPredicateBlock)predicate;

  /// Returns a set of all indexes in the receiver that lie within range and for which the predicate returns YES.
  - (NSIndexSet*)indexesInRange: (NSRange)range options: (NSEnumerationOptions)opts passingTest: (GSIndexSetPredicateBlock)predicate;

  /// Returns a set of all indexes in the receiver for which the predicate returns YES.
  - (NSIndexSet*)indexesPassingTest: (GSIndexSetPredicateBlock)predicate;

  /// Returns a set of all indexes in the receiver for which the predicate returns YES, testing them in the order given by opts.
  - (NSIndexSet*)indexesWithOptions: (NSEnumerationOptions)opts passingTest: (GSIndexSetPredicateBlock)predicate;

  /// Initialise the receiver to contain anIndex. Returns the initialised object or nil if anIndex is NSNotFound.
  - (id)initWithIndex: (NSUInteger)anIndex;

  /// Initialises the receiver with the index values from aSet.
  - (id)initWithIndexSet: (NSIndexSet*)aSet;

  /// Initialise the receiver to contain all index values in aRange. Returns the initialised object or nil if aRange contains NSNotFound.
  - (id)initWithIndexesInRange: (NSRange)aRange;

  /// Returns YES if the receiver contains any index values which lie in aRange, No otherwise.
  - (BOOL)intersectsIndexesInRange: (NSRange)aRange;

  /// Tests two index sets for equality and returns either YES or NO.
  - (BOOL)isEqualToIndexSet: (NSIndexSet*)aSet;

  /// Returns the last index value in the receiver or NSNotFound if the receiver is empty.
  - (NSUInteger)lastIndex;

@end
