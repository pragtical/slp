/// Qualify names in `std` after including `<stacktrace>`.
namespace std {
  /// The basic_stacktrace class template represents a snapshot of the whole stacktrace or its given part. 
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/basic_stacktrace)
  class basic_stacktrace;
  /// Include `<stacktrace>` to use `std::stacktrace`.
  class stacktrace;
  /// The stacktrace_entry class provides operations for querying information about an evaluation in a stacktrace. Each stacktrace_entry object is either empty, or represents an evaluation in a stacktrace.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/stacktrace_entry)
  class stacktrace_entry;
}
/// Qualify names in `std::pmr` after including `<stacktrace>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<stacktrace>`.
  namespace pmr {
    /// Include `<stacktrace>` to use `std::pmr::stacktrace`.
    class stacktrace;
  }
}
