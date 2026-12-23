import 'dart:typed_data';

/// A fixed-length list of 8-bit unsigned integers.
///
/// For long lists, this implementation can be considerably more space- and time-efficient than the default List implementation.
class Uint8ClampedList implements TypedDataList {

  /// Creates a Uint8ClampedList of the same size as the `elements` list and copies over the values clamping when needed.
  ///
  /// Values are clamped to fit in the list when they are copied, the same way storing values clamps them.
  Uint8ClampedList.fromList(List<int> elements);

  /// Creates a Uint8ClampedList of the specified length (in elements), all of whose elements are initially zero.
  ///
  /// The list is backed by a ByteBuffer containing precisely `length` bytes.
  Uint8ClampedList(int length);

  /// Creates a Uint8ClampedList view on a range of elements of `data`.
  ///
  /// Creates a view on the range of `data.buffer` which corresponds to the elements of `data` from `start` until `end`. If `data` is a typed data list, like Uint16List, then the view is on the bytes of the elements with indices from `start` until `end`. If `data` is a ByteData, it's treated like a list of bytes.
  ///
  /// Available since Dart 3.3.
  Uint8ClampedList.sublistView(TypedData data, [ int start = 0, int? end ]);

  /// Creates a Uint8ClampedList view of the specified region in the specified byte `buffer`.
  ///
  /// Changes in the Uint8List will be visible in the byte buffer and vice versa. If the `offsetInBytes` index of the region is not specified, it defaults to zero (the first byte in the byte buffer). If the length is not provided, the view extends to the end of the byte buffer.
  Uint8ClampedList.view(ByteBuffer buffer, [ int offsetInBytes = 0, int? length ]);

  /// A read-only view of this Uint8ClampedList.
  ///
  /// Available since Dart 3.3.
  Uint8ClampedList asUnmodifiableView();

  /// Declared by `dart:typed_data`. Use `static const int bytesPerElement;` on `Uint8ClampedList`.
  static const int bytesPerElement;

  /// The concatenation of this list and `other`.
  ///
  /// If other is also a typed-data integer list, the returned list will be a type-data integer list capable of containing all the elements of this list and of `other`. Otherwise the returned list will be a normal growable `List<int>`.
  List<int> operator +(List<int> other);

  /// Creates a new list containing the elements between `start` and `end`.
  ///
  /// The new list is a `Uint8ClampedList` containing the elements of this list at positions greater than or equal to `start` and less than `end` in the same order as they occur in this list.
  Uint8ClampedList sublist(int start, [ int? end ]);

}
