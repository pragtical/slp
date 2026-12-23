#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSBlockOperation`. Include `<Foundation/Foundation.h>`.
@interface NSBlockOperation : NSOperation

  /// Creates and returns an NSBlockOperationObject and adds the block.
  + (instancetype)blockOperationWithBlock: (GSBlockOperationBlock)block;

  /// Adds the execution block to the NSOperationBlock.
  - (void)addExecutionBlock: (GSBlockOperationBlock)block;

  /// Returns the block added to the NSOperationBlock.
  - (NSArray *)executionBlocks;

@end
