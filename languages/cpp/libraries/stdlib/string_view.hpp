/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Borrow a character range without copying it. Keep the original string alive for the
  /// lifetime of the view.
  class string_view {

    /// Number of elements currently stored.
    size_type size();

    /// Test whether the container has no elements.
    bool empty();

    /// Access an element with bounds checking.
    const char& at(size_type index);

    /// Get an iterator to the beginning of the range.
    iterator begin();

    /// Get the past-the-end iterator. It cannot be dereferenced.
    iterator end();
    /// Access an end element by reference. Check `empty()` first.
    const char& front();
    /// Access an end element by reference. Check `empty()` first.
    const char& back();
    /// Borrow the underlying contiguous storage. Keep the owner alive and avoid operations that
    /// reallocate it.
    const char* data();
    /// Select up to `count` characters starting at `pos`. Starting past the end throws
    /// `std::out_of_range`.
    std::string_view substr(size_type pos = 0, size_type count = npos);
  };
}
