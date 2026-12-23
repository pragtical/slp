import 'dart:typed_data';

/// A fixed-length list of Float64x2 numbers that is viewable as a TypedData.
///
/// For long lists, this implementation will be considerably more space- and time-efficient than the default List implementation.
class Float64x2List implements TypedDataList, TypedData {

  /// Creates a Float64x2List with the same length as the `elements` list and copies over the elements.
  ///
  /// The list is backed by a ByteBuffer containing precisely `elements.length` times 16 bytes.
  Float64x2List.fromList(List<Float64x2> elements);

  /// Creates a Float64x2List of the specified length (in elements), all of whose elements have all lanes set to zero.
  ///
  /// The list is backed by a ByteBuffer containing precisely `length` times 16 bytes.
  Float64x2List(int length);

  /// Creates an Float64x2List view on a range of elements of `data`.
  ///
  /// Creates a view on the range of `data.buffer` which corresponds to the elements of `data` from `start` until `end`. If `data` is a typed data list, like Uint16List, then the view is on the bytes of the elements with indices from `start` until `end`. If `data` is a ByteData, it's treated like a list of bytes.
  Float64x2List.sublistView(TypedData data, [ int start = 0, int? end ]);

  /// Creates a Float64x2List view of the specified region in `buffer`.
  ///
  /// Changes in the Float64x2List will be visible in the byte buffer and vice versa. If the `offsetInBytes` index of the region is not specified, it defaults to zero (the first byte in the byte buffer). If the length is not provided, the view extends to the end of the byte buffer.
  Float64x2List.view(ByteBuffer buffer, [ int offsetInBytes = 0, int? length ]);

  /// A read-only view of this Float64x2List.
  ///
  /// Available since Dart 3.3.
  Float64x2List asUnmodifiableView();

  /// Declared by `dart:typed_data`. Use `static const int bytesPerElement;` on `Float64x2List`.
  static const int bytesPerElement;

  /// The concatenation of this list and `other`.
  ///
  /// If `other` is also a Float64x2List, the result is a new Float64x2List, otherwise the result is a normal growable `List<Float64x2>`.
  List<Float64x2> operator +(List<Float64x2> other);

  /// Creates a new list containing the elements between `start` and `end`.
  ///
  /// The new list is a `Float64x2List` containing the elements of this list at positions greater than or equal to `start` and less than `end` in the same order as they occur in this list.
  Float64x2List sublist(int start, [ int? end ]);

}
