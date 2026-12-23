/// Qualify names in `std` after including `<source_location>`.
namespace std {
  /// The std::source_location class represents certain information about the source code, such as file names, line numbers, and function names. 
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/source_location)
  class source_location {
    /// Returns an implementation-defined value representing some offset from the start of the line represented by this object (i.e., the column number). Column numbers are presumed to be 1-indexed.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/source_location/column)
    std::uint_least32_t column();
    /// Constructs a new source_location object corresponding to the location of the call site.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/source_location/current)
    static consteval source_location current();
    /// Returns the name of the current source file represented by this object, represented as a null-terminated byte string.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/source_location/file_name)
    const char* file_name();
    /// Returns the name of the function associated with the position represented by this object, if any.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/source_location/function_name)
    const char* function_name();
    /// Returns the line number represented by this object.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/source_location/line)
    std::uint_least32_t line();
  };
}
