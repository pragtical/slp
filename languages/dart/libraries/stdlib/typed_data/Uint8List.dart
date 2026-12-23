import 'dart:typed_data';

/// A fixed-length list of 8-bit unsigned integers.
///
/// For long lists, this implementation can be considerably more space- and time-efficient than the default List implementation.
class Uint8List implements TypedDataList {

  /// Creates a Uint8List with the same length as the `elements` list and copies over the elements.
  ///
  /// Values are truncated to fit in the list when they are copied, the same way storing values truncates them.
  Uint8List.fromList(List<int> elements);

  /// Creates a Uint8List of the specified length (in elements), all of whose elements are initially zero.
  ///
  /// The list is backed by a ByteBuffer containing precisely `length` bytes.
  Uint8List(int length);

  /// Creates a Uint8List view on a range of elements of `data`.
  ///
  /// Creates a view on the range of `data.buffer` which corresponds to the elements of `data` from `start` until `end`. If `data` is a typed data list, like Uint16List, then the view is on the bytes of the elements with indices from `start` until `end`. If `data` is a ByteData, it's treated like a list of bytes.
  Uint8List.sublistView(TypedData data, [ int start = 0, int? end ]);

  /// Creates a Uint8List view of the specified region in `buffer`.
  ///
  /// Changes in the Uint8List will be visible in the byte buffer and vice versa. If the `offsetInBytes` index of the region is not specified, it defaults to zero (the first byte in the byte buffer). If the length is not provided, the view extends to the end of the byte buffer.
  Uint8List.view(ByteBuffer buffer, [ int offsetInBytes = 0, int? length ]);

  /// A read-only view of this Uint8List.
  ///
  /// Available since Dart 3.3.
  Uint8List asUnmodifiableView();

  /// Declared by `dart:typed_data`. Use `static const int bytesPerElement;` on `Uint8List`.
  static const int bytesPerElement;

  /// Returns a concatenation of this list and `other`.
  ///
  /// If `other` is also a typed-data list, then the return list will be a typed data list capable of holding both unsigned 8-bit integers and the elements of `other`, otherwise it'll be a normal list of integers.
  List<int> operator +(List<int> other);

  /// Creates a new list containing the elements between `start` and `end`.
  ///
  /// The new list is a `Uint8List` containing the elements of this list at positions greater than or equal to `start` and less than `end` in the same order as they occur in this list.
  Uint8List sublist(int start, [ int? end ]);

}
