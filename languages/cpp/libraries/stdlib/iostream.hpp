/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Standard input stream. Test extraction with `if (std::cin >> value)`.
  extern std::istream cin;
  /// Standard output stream. Use `std::cout << message << '\n'` for a line of output.
  extern std::ostream cout;
  /// Standard error output for diagnostics, independent of `std::cout` redirection.
  extern std::ostream cerr;
}
