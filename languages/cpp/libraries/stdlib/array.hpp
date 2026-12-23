/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Fixed-size contiguous storage. Both the element type and length are part of the type.
  class array {

    /// Number of elements currently stored.
    size_type size();

    /// Test whether the container has no elements.
    bool empty();

    /// Access an element with bounds checking.
    T& at(size_type index);

    /// Get an iterator to the beginning of the range.
    iterator begin();

    /// Get the past-the-end iterator. It cannot be dereferenced.
    iterator end();
    /// Access an end element by reference. Check `empty()` first.
    T& front();
    /// Access an end element by reference. Check `empty()` first.
    T& back();
    /// Borrow the underlying contiguous storage. Keep the owner alive and avoid operations that
    /// reallocate it.
    T* data();
    /// Assign the supplied value to every element.
    void fill(const T &value);
  };
}
