import 'dart:typed_data';

/// A fixed-length list of IEEE 754 double-precision binary floating-point numbers that is viewable as a TypedData.
///
/// For long lists, this implementation can be considerably more space- and time-efficient than the default List implementation.
class Float64List implements TypedDataList {

  /// Creates a Float64List with the same length as the `elements` list and copies over the elements.
  ///
  /// The list is backed by a ByteBuffer containing precisely `elements.length` times 8 bytes.
  Float64List.fromList(List<double> elements);

  /// Creates a Float64List of the specified length (in elements), all of whose elements are initially zero.
  ///
  /// The list is backed by a ByteBuffer containing precisely `length` times 8 bytes.
  Float64List(int length);

  /// Creates a Float64List view on a range of elements of `data`.
  ///
  /// Creates a view on the range of `data.buffer` which corresponds to the elements of `data` from `start` until `end`. If `data` is a typed data list, like Uint16List, then the view is on the bytes of the elements with indices from `start` until `end`. If `data` is a ByteData, it's treated like a list of bytes.
  Float64List.sublistView(TypedData data, [ int start = 0, int? end ]);

  /// Creates a Float64List view of the specified region in `buffer`.
  ///
  /// Changes in the Float64List will be visible in the byte buffer and vice versa. If the `offsetInBytes` index of the region is not specified, it defaults to zero (the first byte in the byte buffer). If the length is not provided, the view extends to the end of the byte buffer.
  Float64List.view(ByteBuffer buffer, [ int offsetInBytes = 0, int? length ]);

  /// A read-only view of this Float64List.
  ///
  /// Available since Dart 3.3.
  Float64List asUnmodifiableView();

  /// Declared by `dart:typed_data`. Use `static const int bytesPerElement;` on `Float64List`.
  static const int bytesPerElement;

  /// The concatenation of this list and `other`.
  ///
  /// If other is also a typed-data floating point number list, the returned list will be a type-data float list capable of containing all the elements of this list and of `other`. Otherwise the returned list will be a normal growable `List<double>`.
  List<double> operator +(List<double> other);

  /// Creates a new list containing the elements between `start` and `end`.
  ///
  /// The new list is a `Float64List` containing the elements of this list at positions greater than or equal to `start` and less than `end` in the same order as they occur in this list.
  Float64List sublist(int start, [ int? end ]);

}
