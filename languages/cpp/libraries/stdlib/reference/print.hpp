/// Qualify names in `std` after including `<print>`.
namespace std {
  /// Format args according to the format string fmt, and print the result to an output stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/print)
  void print(std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and print the result to an output stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/print)
  void print(std::FILE* stream, std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt with appended '\n' (which means that each output ends with a new-line), and print the result to a stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/println)
  void println(std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt with appended '\n' (which means that each output ends with a new-line), and print the result to a stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/println)
  void println(std::FILE* stream, std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt with appended '\n' (which means that each output ends with a new-line), and print the result to a stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/println)
  void println();
  /// Format args according to the format string fmt with appended '\n' (which means that each output ends with a new-line), and print the result to a stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/println)
  void println(std::FILE* stream);
  /// Format args according to the format string fmt, and writes the result to the output stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/vprint_nonunicode)
  void vprint_nonunicode(std::FILE* stream, std::string_view fmt, std::format_args args);
  /// Format args according to the format string fmt, and writes the result to the output stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/vprint_nonunicode)
  void vprint_nonunicode_buffered(std::FILE* stream, std::string_view fmt, std::format_args args);
  /// Format args according to the format string fmt, and writes the result to the output stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/vprint_nonunicode)
  void vprint_nonunicode_buffered(std::string_view fmt, std::format_args args);
  /// Format args according to the format string fmt, and writes the result to the output stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/vprint_unicode)
  void vprint_unicode(std::FILE* stream, std::string_view fmt, std::format_args args);
  /// Format args according to the format string fmt, and writes the result to the output stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/vprint_unicode)
  void vprint_unicode_buffered(std::FILE* stream, std::string_view fmt, std::format_args args);
  /// Format args according to the format string fmt, and writes the result to the output stream.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/vprint_unicode)
  void vprint_unicode_buffered(std::string_view fmt, std::format_args args);
}
