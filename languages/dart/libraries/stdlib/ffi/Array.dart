import 'dart:ffi';

/// A fixed-sized array of `T`s.
class Array implements NativeType {

  /// Annotation to specify Array dimensions in Structs.
  ///
  /// Do not invoke in normal code.
  Array.multi(List<int> dimensions);

  /// Annotation to specify Array dimensions in Structs.
  ///
  /// Do not invoke in normal code.
  Array(int dimension1, [ int dimension2, int dimension3, int dimension4, int dimension5, ]);

  /// Annotation to specify a variable length Array in Structs.
  ///
  /// Can only be used on the last field of a struct. The last field of the struct is not taken into account in sizeOf. Using an AllocatorAlloc.call will not allocate any backing storage for the variable length array. Instead use Allocator.allocate and calculate the required number of bytes manually.
  Array.variable([ int dimension2, int dimension3, int dimension4, int dimension5, ]);

  /// Annotation to a variable length Array in Structs.
  ///
  /// The variable length is always the outermost dimension of the array.
  Array.variableMulti(List<int> dimensions, { @Since.new('3.7') int variableDimension, });

  /// Annotation to specify a variable length Array with a configurable variable dimension (`dimension1`) in Structs.
  ///
  /// Can only be used on the last field of a struct. When `dimension1` is set to a value greater than zero (`0`), the last field of the struct is taken into account in sizeOf and AllocatorAlloc.call. This is particularly useful when working with Windows APIs, where most structs with variable length arrays are defined to have an initial dimension of one (`1`).
  Array.variableWithVariableDimension([ int dimension1, int dimension2, int dimension3, int dimension4, int dimension5, ]);

}
