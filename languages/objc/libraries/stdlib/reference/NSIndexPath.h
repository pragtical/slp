#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSIndexPath`. Include `<Foundation/Foundation.h>`.
@interface NSIndexPath : NSObject

  /// Return a path containing an item number and section.
  + (instancetype)indexPathForItem: (NSInteger)item inSection: (NSInteger)section;

  /// Return a path containing row number and section.
  + (instancetype)indexPathForRow: (NSInteger)item inSection: (NSInteger)section;

  /// Return a path containing the single value anIndex.
  + (instancetype)indexPathWithIndex: (NSUInteger)anIndex;

  /// Return a path containing all the indexes in the supplied array.
  + (instancetype)indexPathWithIndexes: (NSUInteger*)indexes length: (NSUInteger)length;

  /// Compares other with the receiver. Returns NSOrderedSame if the two are identical. Returns NSOrderedAscending if other is less than the receiver in a depth-wise comparison. Returns NSOrderedDescending otherwise.
  - (NSComparisonResult)compare: (NSIndexPath*)other;

  /// Copies all index values from the receiver into aBuffer.
  - (void)getIndexes: (NSUInteger*)aBuffer;

  /// Return the index at the specified position or NSNotFound if there is no index at the specified position.
  - (NSUInteger)indexAtPosition: (NSUInteger)position;

  /// Return path formed by adding anIndex to the receiver.
  - (NSIndexPath *)indexPathByAddingIndex: (NSUInteger)anIndex;

  /// Return path formed by removing the last index from the receiver.
  - (NSIndexPath *)indexPathByRemovingLastIndex;

  /// Returns the shared instance containing the specified index, creating it and destroying the receiver if necessary.
  - (id)initWithIndex: (NSUInteger)anIndex;

  /// Returns the shared instance containing the specified index array, creating it and destroying the receiver if necessary.
  - (id)initWithIndexes: (NSUInteger*)indexes length: (NSUInteger)length;

  /// Return an index number identifying an item in a collection view
  - (NSInteger)item;

  /// Returns the number of index values present in the receiver.
  - (NSUInteger)length;

  /// Return an index number identifying a section in a collection view
  - (NSInteger)section;

@end
