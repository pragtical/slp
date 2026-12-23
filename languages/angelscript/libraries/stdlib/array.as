/// Resizable sequence. Use `array<int> values` and append with `values.insertLast(42)`.
/// Available when the host registers this SDK add-on.
class array {
  /// Returns the length of the array.
  uint length();

  /// Sets the new length of the array.
  void resize(uint);

  /// Reverses the order of the elements in the array.
  void reverse();

  /// Insert one value at `index`. Later elements shift right. Use `items.insertAt(0, value)`
  /// to prepend it.
  void insertAt(uint index, const T& in value);

  /// Insert all elements of `arr` at `index`, preserving their order. The original suffix
  /// moves to the right.
  void insertAt(uint index, const array<T>& arr);

  /// Append one element, increasing the array length by one. Use `items.insertLast(value)` to
  /// grow the sequence.
  void insertLast(const T& in);

  /// Removes the element at the specified index.
  void removeAt(uint index);

  /// Remove the last element. Check `length()` first to avoid removing from an empty array.
  void removeLast();

  /// Erase `count` consecutive elements beginning at `start`. For example,
  /// `items.removeRange(0, 2)` removes the first two elements.
  void removeRange(uint start, uint count);

  /// Sort the entire array in ascending order, in place. For objects the comparison uses
  /// `opCmp`. For example, `values.sortAsc();` puts the smallest value first.
  void sortAsc();

  /// Sort `count` elements in ascending order beginning at `startAt`. For example,
  /// `values.sortAsc(1, 3)` sorts indices 1 through 3 and leaves the rest unchanged.
  void sortAsc(uint startAt, uint count);

  /// Sort the entire array in descending order. Use `values.sortDesc();` to put the largest
  /// value first.
  void sortDesc();

  /// Sort the range starting at `startAt` in descending order. The second argument counts
  /// elements, so `values.sortDesc(0, 3)` changes only the first three.
  void sortDesc(uint startAt, uint count);

  /// Sort in place using a callback. Return true if the first argument belongs before the
  /// second. Omit the range to sort all elements.
  void sort(const less &in compareFunc, uint startAt = 0, uint count = uint(-1));

  /// Find the first element equal to `value` or return `-1`. Object comparisons use
  /// `opEquals` or `opCmp`.
  int find(const T& in);

  /// Search for `value` starting at `startAt`. To find a subsequent match, pass the previous
  /// index plus one. Returns `-1` on failure.
  int find(uint startAt, const T& in);

  /// Search by object identity. The result is the index of the same object or `-1` if only
  /// equal copies exist.
  int findByRef(const T& in);

  /// Search for the same object starting at `startAt`, skipping earlier references. Returns
  /// `-1` if no match remains.
  int findByRef(uint startAt, const T& in);
}
