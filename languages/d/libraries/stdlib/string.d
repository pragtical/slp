/// Text value. Use the library’s comparison and slicing operations when working with
/// substrings.
class string {
  /// Return the number of elements. The final valid zero-based index of a nonempty sequence
  /// is one less than its length.
  size_t length;
  /// Allocate a mutable copy of the array data.
  char[] dup;
  /// Allocate an immutable copy suitable for storing independently of the input.
  string idup;
  /// Borrow a pointer to the underlying data. Keep the array alive and check its length
  /// before dereferencing.
  immutable(char)* ptr;
}
