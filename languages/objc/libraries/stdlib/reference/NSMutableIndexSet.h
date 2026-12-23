#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSMutableIndexSet`. Include `<Foundation/Foundation.h>`.
@interface NSMutableIndexSet : NSIndexSet

  /// Adds anIndex to the set of indexes stored in the receiver.
  - (void)addIndex: (NSUInteger)anIndex;

  /// Adds all the indexes from aSet to the set of indexes stored in the receiver.
  - (void)addIndexes: (NSIndexSet*)aSet;

  /// Adds all the indexes in aRange to the set of indexes stored in the receiver.
  - (void)addIndexesInRange: (NSRange)aRange;

  /// Removes all indexes stored in the receiver.
  - (void)removeAllIndexes;

  /// Removes anIndex from the set of indexes stored in the receiver.
  - (void)removeIndex: (NSUInteger)anIndex;

  /// Removes all the indexes in aSet from the set of indexes stored in the receiver.
  - (void)removeIndexes: (NSIndexSet*)aSet;

  /// Removes all the indexes in aRange from the set of indexes stored in the receiver.
  - (void)removeIndexesInRange: (NSRange)aRange;

  /// Moves all the indexes from anIndex upwards by the amount specified. If amount is negative, index values below anIndex will be overwritten by the shifted values. If amount is positive, a 'hole' will be left in the index range after anIndex.
  - (void)shiftIndexesStartingAtIndex: (NSUInteger)anIndex by: (NSInteger)amount;

@end
