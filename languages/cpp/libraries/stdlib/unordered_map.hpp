/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Hash table mapping each unique key to a value. Iteration order can change after
  /// rehashing.
  class unordered_map {

    /// Return the number of elements currently stored.
    size_type size();

    /// Test whether the container has no elements.
    bool empty();
    /// Erase every element and leave the container empty.
    void clear();

    /// Get an iterator to the beginning of the range.
    iterator begin();

    /// Get the past-the-end iterator. It cannot be dereferenced.
    iterator end();
    /// Locate the matching element. Compare the result against the end iterator before
    /// dereferencing.
    iterator find(const Key &key);

    /// Test whether the specified value occurs in the receiver.
    bool contains(const Key &key);
    /// Count matching elements. In a container with unique keys the result is either zero or
    /// one.
    size_type count(const Key &key);
    /// Remove the selected element or key. Iterators to erased elements become invalid.
    size_type erase(const Key &key);
    /// Access an existing element with bounds checking. An invalid index or missing key throws
    /// `std::out_of_range`.
    T& at(const Key &key);
  };
}
