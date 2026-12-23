/// Qualify names in `std` after including `<format>`.
namespace std {
  /// Provides access to a formatting argument.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_arg)
  class basic_format_arg {
  };
  /// Provides access to formatting arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_args)
  class basic_format_args {
  };
  /// Provides access to formatting state consisting of the formatting arguments and the output iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_context)
  class basic_format_context {
  };
  /// Provides access to the format string parsing state consisting of the format string range being parsed and the argument counter for automatic indexing.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_parse_context)
  class basic_format_parse_context {
  };
  /// Class template std::basic_format_string wraps a std::basic_string_view that will be used by formatting functions.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_string)
  class basic_format_string;
  /// This template can be used by implementations to enable efficient implementations of std::print and std::println.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/enable_nonlocking_formatter_optimization)
  extern auto enable_nonlocking_formatter_optimization;
  /// Format args according to the format string fmt, and return the result as a string. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format)
  std::string format(std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and return the result as a string. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format)
  std::wstring format(std::wformat_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and return the result as a string. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format)
  std::string format(const std::locale& loc, std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and return the result as a string. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format)
  std::wstring format(const std::locale& loc, std::wformat_string<Args...> fmt, Args&&... args);
  /// Provides access to formatting arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_args)
  class format_args {
  };
  /// Provides access to formatting state consisting of the formatting arguments and the output iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_context)
  class format_context {
  };
  /// Defines the type of exception object thrown to report errors in the formatting library.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_error)
  class format_error {
  };
  /// The variable template format_kind selects an appropriate std::range_format for a range R.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_kind)
  extern auto format_kind;
  /// Provides access to the format string parsing state consisting of the format string range being parsed and the argument counter for automatic indexing.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_parse_context)
  class format_parse_context {
  };
  /// Class template std::basic_format_string wraps a std::basic_string_view that will be used by formatting functions.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_string)
  class format_string;
  /// Format args according to the format string fmt, and write the result to the output iterator out. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to)
  OutputIt format_to(OutputIt out, std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and write the result to the output iterator out. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to)
  OutputIt format_to(OutputIt out, std::wformat_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and write the result to the output iterator out. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to)
  OutputIt format_to(OutputIt out, const std::locale& loc, std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and write the result to the output iterator out. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to)
  OutputIt format_to(OutputIt out, const std::locale& loc, std::wformat_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and write the result to the output iterator out. At most n characters are written. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to_n)
  std::format_to_n_result<OutputIt> format_to_n(OutputIt out, std::iter_difference_t<OutputIt> n, std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and write the result to the output iterator out. At most n characters are written. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to_n)
  std::format_to_n_result<OutputIt> format_to_n(OutputIt out, std::iter_difference_t<OutputIt> n, std::wformat_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and write the result to the output iterator out. At most n characters are written. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to_n)
  std::format_to_n_result<OutputIt> format_to_n(OutputIt out, std::iter_difference_t<OutputIt> n, const std::locale& loc, std::format_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and write the result to the output iterator out. At most n characters are written. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to_n)
  std::format_to_n_result<OutputIt> format_to_n(OutputIt out, std::iter_difference_t<OutputIt> n, const std::locale& loc, std::wformat_string<Args...> fmt, Args&&... args);
  /// Format args according to the format string fmt, and write the result to the output iterator out. At most n characters are written. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/format_to_n)
  class format_to_n_result {
  };
  /// The concept formattable specifies that std::formatter<std::remove_cvref_t<T>, CharT> meets the requirements of BasicFormatter and Formatter (if std::remove_reference_t<T> is const-qualified).
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/formattable)
  auto formattable(...);
  /// Determine the total number of characters in the formatted string by formatting args according to the format string fmt. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/formatted_size)
  std::size_t formatted_size(std::format_string<Args...> fmt, Args&&... args);
  /// Determine the total number of characters in the formatted string by formatting args according to the format string fmt. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/formatted_size)
  std::size_t formatted_size(std::wformat_string<Args...> fmt, Args&&... args);
  /// Determine the total number of characters in the formatted string by formatting args according to the format string fmt. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/formatted_size)
  std::size_t formatted_size(const std::locale& loc, std::format_string<Args...> fmt, Args&&... args);
  /// Determine the total number of characters in the formatted string by formatting args according to the format string fmt. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/formatted_size)
  std::size_t formatted_size(const std::locale& loc, std::wformat_string<Args...> fmt, Args&&... args);
  /// The enabled specializations of std::formatter define formatting rules for a given type. Enabled specializations meet the BasicFormatter requirements, and, unless otherwise specified, also meet the Formatter requirements.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/formatter)
  class formatter {
  };
  /// Returns an object that stores an array of formatting arguments and can be implicitly converted to std::basic_format_args<Context>.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/make_format_args)
  /*format-arg-store*/<Context, Args...> make_format_args(Args&... args);
  /// Returns an object that stores an array of formatting arguments and can be implicitly converted to std::basic_format_args<Context>.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/make_format_args)
  /*format-arg-store*/<std::wformat_context, Args...> make_wformat_args(Args&... args);
  /// Specifies how a range should be formatted.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/range_format)
  class range_format;
  /// std::range_formatter is a helper class template for implementing range std::formatter specializations.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/range_formatter)
  class range_formatter;
  /// Returns an object that stores a runtime format string directly usable in user-oriented formatting functions and can be implicitly converted to std::basic_format_string.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/runtime_format)
  /*runtime-format-string*/<char> runtime_format(std::string_view fmt);
  /// Returns an object that stores a runtime format string directly usable in user-oriented formatting functions and can be implicitly converted to std::basic_format_string.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/runtime_format)
  /*runtime-format-string*/<wchar_t> runtime_format(std::wstring_view fmt);
  /// Format arguments held by args according to the format string fmt, and return the result as a string. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/vformat)
  std::string vformat(std::string_view fmt, std::format_args args);
  /// Format arguments held by args according to the format string fmt, and return the result as a string. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/vformat)
  std::wstring vformat(std::wstring_view fmt, std::wformat_args args);
  /// Format arguments held by args according to the format string fmt, and return the result as a string. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/vformat)
  std::string vformat(const std::locale& loc, std::string_view fmt, std::format_args args);
  /// Format arguments held by args according to the format string fmt, and return the result as a string. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/vformat)
  std::wstring vformat(const std::locale& loc, std::wstring_view fmt, std::wformat_args args);
  /// Format arguments held by args according to the format string fmt, and write the result to the output iterator out. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/vformat_to)
  OutputIt vformat_to(OutputIt out, std::string_view fmt, std::format_args args);
  /// Format arguments held by args according to the format string fmt, and write the result to the output iterator out. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/vformat_to)
  OutputIt vformat_to(OutputIt out, std::wstring_view fmt, std::wformat_args args);
  /// Format arguments held by args according to the format string fmt, and write the result to the output iterator out. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/vformat_to)
  OutputIt vformat_to(OutputIt out, const std::locale& loc, std::string_view fmt, std::format_args args);
  /// Format arguments held by args according to the format string fmt, and write the result to the output iterator out. If present, loc is used for locale-specific formatting.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/vformat_to)
  OutputIt vformat_to(OutputIt out, const std::locale& loc, std::wstring_view fmt, std::wformat_args args);
  /// Applies the visitor vis to the object contained in arg.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/visit_format_arg)
  /* see below */ visit_format_arg(Visitor&& vis, std::basic_format_arg<Context> arg);
  /// Provides access to formatting arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_args)
  class wformat_args {
  };
  /// Provides access to formatting state consisting of the formatting arguments and the output iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_context)
  class wformat_context {
  };
  /// Provides access to the format string parsing state consisting of the format string range being parsed and the argument counter for automatic indexing.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_parse_context)
  class wformat_parse_context {
  };
  /// Class template std::basic_format_string wraps a std::basic_string_view that will be used by formatting functions.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/format/basic_format_string)
  class wformat_string;
}
