/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Own a mutable sequence of characters. Use `c_str()` when a C API needs a terminated
  /// string.
  class string {
    /// Construct an empty string. Use `reserve` if you know the final size.
    string();

    /// Repeat one character, as in `std::string indent(4, ' ')`.
    string(size_type count, char ch, const Allocator& alloc = Allocator());

    /// Copy a null-terminated string. Pass a count for buffers with embedded zeros.
    string(const char* text, const Allocator& alloc = Allocator());

    /// Copy exactly `count` characters. The source must contain that many
    /// readable bytes and need not have a trailing null.
    string(const char* text, size_type count, const Allocator& alloc = Allocator());

    /// Copy the substring starting at `pos`. A position past the end throws
    /// `std::out_of_range`. The default count copies through the end.
    string(const string& other, size_type pos, size_type count = npos, const Allocator& alloc = Allocator());

    /// Copy a character range, excluding the element at `last`.
    string(InputIt first, InputIt last, const Allocator& alloc = Allocator());

    /// Copy the contents of `other` into an independent string.
    string(const string& other);

    /// Move the contents of `other` into this string. Reassign the source
    /// before relying on a particular value.
    string(string&& other);

    /// Number of elements currently stored.
    size_type size();

    /// Test whether the container has no elements.
    bool empty();

    /// Access an element with bounds checking.
    char& at(size_type index);

    /// Get an iterator to the beginning of the range.
    iterator begin();

    /// Get the past-the-end iterator. It cannot be dereferenced.
    iterator end();
    /// Access an end element by reference. Check `empty()` first.
    char& front();
    /// Access an end element by reference. Check `empty()` first.
    char& back();
    /// Borrow the underlying contiguous storage. Keep the owner alive and avoid operations that
    /// reallocate it.
    char* data();
    /// Erase every element and leave the container empty.
    void clear();

    /// Append a copy of *item* to the end of the container.
    void push_back(const char &item);
    /// Remove the final element. Read `back()` first if you need the value.
    void pop_back();

    /// Request storage for at least the given capacity without changing the size.
    void reserve(size_type capacity);
    /// Return the number of elements that fit before a new allocation is needed.
    size_type capacity();
    /// Grow or shrink the sequence to the requested number of elements. Shrinking destroys
    /// trailing elements.
    void resize(size_type size);
    /// Add an element. For unique keys inspect the returned insertion status to detect a
    /// duplicate.
    iterator insert(const_iterator pos, const char &item);
    /// Remove the selected element or key. Iterators to erased elements become invalid.
    iterator erase(const_iterator pos);
    /// Borrow a null-terminated pointer. A later mutation of the string can invalidate it.
    const char* c_str();
    /// Locate the matching element. Compare the result against the end iterator before
    /// dereferencing.
    size_type find(const string &text, size_type pos = 0);
    /// Select up to `count` characters starting at `pos`. Starting past the end throws
    /// `std::out_of_range`.
    std::string substr(size_type pos = 0, size_type count = npos);
    /// Extend the string with the supplied characters and return the updated string by
    /// reference.
    std::string& append(const string &text);
  };

  /// Get a text representation of the value.
  std::string to_string(int value);
}
