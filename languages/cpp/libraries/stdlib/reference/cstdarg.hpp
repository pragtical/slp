/// Qualify names in `std` after including `<cstdarg>`.
namespace std {
  /// va_list is a complete object type (in practice, a unique built-in type or char*) suitable for holding the information needed by the macros va_start, va_copy, va_arg, and va_end.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/variadic/va_list)
  class va_list;
}
