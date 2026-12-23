#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSValueTransformer`. Include `<Foundation/Foundation.h>`.
@interface NSValueTransformer : NSObject

  /// Returns a flag indicating whether the transformer permits reverse transformations.
  + (BOOL)allowsReverseTransformation;

  /// Registers transformer to handle transformations with the specified name.
  + (void)setValueTransformer: (NSValueTransformer *)transformer forName: (NSString *)name;

  /// Returns the class of the value produced by this transformer.
  + (Class)transformedValueClass;

  /// Returns the transformer registered for the specified name, or nil if no transformer is registered for name. If no transformer is found, but the name corresponds to a valid NSValueTransformer subclass name, the receiver instantiates this subclass using -init and registers it automatically for name.
  + (NSValueTransformer *)valueTransformerForName: (NSString *)name;

  /// Returns an array listing the names of all registered value transformers.
  + (NSArray *)valueTransformerNames;

  /// Performs a reverse transformation on the specified value and returns the resulting object. The default implementation raises an exception if +allowsReverseTransformation returns NO, otherwise it calls -transformedValue: and returns the result.
  - (id)reverseTransformedValue: (id)value;

  /// Subclasses should override this method to perform the actual transformation (and reverse transformation if applicable) and return the result.
  - (id)transformedValue: (id)value;

@end
