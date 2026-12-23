#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSValue`. Include `<Foundation/Foundation.h>`.
@interface NSValue : NSObject

  /// Create new instance with specified value (a pointer) of given type, which is a string code obtainable through the compile-time operator @encode(...) . For example: NSValue *theValue = [NSValue value: &n withObjCType: @encode(int)];
  + (NSValue*)value: (const void*)value withObjCType: (const char*)type;

  /// Used by value: withObjCType: to determine the concrete subclass to alloc.
  + (Class)valueClassWithObjCType: (const char*)type;

  /// Synonym for value:withObjCType: .
  + (NSValue*)valueWithBytes: (const void*)value objCType: (const char*)type;

  /// Convenience method to create instance holding an NSEdgeInsets structure.
  + (NSValue*)valueWithEdgeInsets: (NSEdgeInsets)insets;

  /// Create new instance holding anObject. This is useful if you want to add anObject to a collection such as [NSArray] but don't want it to be retained (a weak reference).
  + (NSValue*)valueWithNonretainedObject: (id)anObject;

  /// Convenience method to create instance holding an NSPoint structure.
  + (NSValue*)valueWithPoint: (NSPoint)point;

  /// Convenience method to create instance holding a pointer. Same as using @encode(void *) in +value:withObjCType: .
  + (NSValue*)valueWithPointer: (const void*)pointer;

  /// Convenience method to create instance holding an NSRange structure.
  + (NSValue*)valueWithRange: (NSRange)range;

  /// Convenience method to create instance holding an NSRect structure.
  + (NSValue*)valueWithRect: (NSRect)rect;

  /// Convenience method to create instance holding an NSSize structure.
  + (NSValue*)valueWithSize: (NSSize)size;

  /// If receiver was initialized with an NSEdgeInsets value, return it, else raises NSInternalInconsistencyException .
  - (NSEdgeInsets)edgeInsetsValue;

  /// Copies bytes from the pointer receiver was initialized with into buffer pointed to by value. Number of bytes copied is determined by the type. If type was a void * pointer or object id, the memory address itself is copied.
  - (void)getValue: (void*)value;

  /// Initialize with value of type, parallel to value:withObjCType: .
  - (id)initWithBytes: (const void*)data objCType: (const char*)type;

  /// Compares this instance to another NSValue . For equality, both contents and declared type of the two values must match. NB. values encapsulating objects are considered eqaul if the addresses of those objects are identical, they do not send -isEqual: to the wrapped objects.
  - (BOOL)isEqualToValue: (NSValue*)other;

  /// If receiver was initialized with an object ID, return it, else raises NSInternalInconsistencyException .
  - (id)nonretainedObjectValue;

  /// Returns the string @encode(...) compatible type the receiver was initialized with.
  - (const char*)objCType;

  /// If receiver was initialized with an NSPoint value, return it, else raises NSInternalInconsistencyException .
  - (NSPoint)pointValue;

  /// If receiver was initialized with a void * pointer, return it, else raises NSInternalInconsistencyException .
  - (void*)pointerValue;

  /// If receiver was initialized with an NSRange value, return it, else raises NSInternalInconsistencyException .
  - (NSRange)rangeValue;

  /// If receiver was initialized with an NSRect value, return it, else raises NSInternalInconsistencyException .
  - (NSRect)rectValue;

  /// If receiver was initialized with an NSSize value, return it, else raises NSInternalInconsistencyException .
  - (NSSize)sizeValue;

@end
