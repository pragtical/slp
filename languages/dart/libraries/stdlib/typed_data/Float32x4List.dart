import 'dart:typed_data';

/// A fixed-length list of Float32x4 numbers that is viewable as a TypedData.
///
/// For long lists, this implementation will be considerably more space- and time-efficient than the default List implementation.
class Float32x4List implements TypedDataList, TypedData {

  /// Creates a Float32x4List with the same length as the `elements` list and copies over the elements.
  ///
  /// The list is backed by a ByteBuffer containing precisely `elements.length` times 16 bytes.
  Float32x4List.fromList(List<Float32x4> elements);

  /// Creates a Float32x4List of the specified length (in elements), all of whose elements are initially zero.
  ///
  /// The list is backed by a ByteBuffer containing precisely `length` times 16 bytes.
  Float32x4List(int length);

  /// Creates a Float32x4List view on a range of elements of `data`.
  ///
  /// Creates a view on the range of `data.buffer` which corresponds to the elements of `data` from `start` until `end`. If `data` is a typed data list, like Uint16List, then the view is on the bytes of the elements with indices from `start` until `end`. If `data` is a ByteData, it's treated like a list of bytes.
  Float32x4List.sublistView(TypedData data, [ int start = 0, int? end ]);

  /// Creates a Float32x4List view of the specified region in `buffer`.
  ///
  /// Changes in the Float32x4List will be visible in the byte buffer and vice versa. If the `offsetInBytes` index of the region is not specified, it defaults to zero (the first byte in the byte buffer). If the length is not provided, the view extends to the end of the byte buffer.
  Float32x4List.view(ByteBuffer buffer, [ int offsetInBytes = 0, int? length ]);

  /// A read-only view of this Float32x4List.
  ///
  /// Available since Dart 3.3.
  Float32x4List asUnmodifiableView();

  /// Declared by `dart:typed_data`. Use `static const int bytesPerElement;` on `Float32x4List`.
  static const int bytesPerElement;

  /// The concatenation of this list and `other`.
  ///
  /// If `other` is also a Float32x4List, the result is a new Float32x4List, otherwise the result is a normal growable `List<Float32x4>`.
  List<Float32x4> operator +(List<Float32x4> other);

  /// Creates a new list containing the elements between `start` and `end`.
  ///
  /// The new list is a `Float32x4List` containing the elements of this list at positions greater than or equal to `start` and less than `end` in the same order as they occur in this list.
  Float32x4List sublist(int start, [ int? end ]);

}
