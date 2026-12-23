/// Qualify names in `std` after including `<regex>`.
namespace std {
  /// The class template basic_regex provides a general framework for holding regular expressions.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex)
  class basic_regex {
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const basic_regex& other);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(basic_regex&& other);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const CharT* s, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const CharT* ptr, std::size_t count, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const std::basic_string<CharT,ST,SA>& str, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(InputIt first, InputIt last, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(std::initializer_list<CharT> ilist, flag_type f = std::regex_constants::ECMAScript);
    /// Returns the regular expression syntax flags as set in the constructor or the last call to assign().
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/flags)
    flag_type flags();
    /// Returns the current locale associated with the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/getloc)
    locale_type getloc();
    /// Replaces the current locale with loc. The regular expression does not match any character sequence after the call.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/imbue)
    locale_type imbue(locale_type loc);
    /// Returns the number of marked sub-expressions (also known as capture groups) within the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/mark_count)
    unsigned mark_count();
    /// Exchanges the contents of two regular expressions.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/swap)
    void swap(basic_regex& other);
  };
  /// The class template std::match_results holds a collection of character sequences that represent the result of a regular expression match.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results)
  class cmatch {
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    iterator begin();
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    const_iterator cbegin();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    const_iterator cend();
    /// Checks whether the match was successful.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/empty)
    bool empty();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    iterator end();
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const char_type* fmt_first, const char_type* fmt_last, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    std::basic_string<char_type,ST,SA> format(const std::basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    string_type format(const char_type* fmt_s, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// Returns the allocator associated with the object.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/get_allocator)
    allocator_type get_allocator();
    /// Returns the length of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/length)
    difference_type length(size_type n = 0);
    /// Returns the maximum number of submatches the match_results type is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest number of submatches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/max_size)
    size_type max_size();
    /// Returns the position of the first character of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/position)
    difference_type position(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the start of the beginning of the target sequence and the start of the entire match of the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/prefix)
    const_reference prefix();
    /// Indicates if the match results are ready (valid) or not.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/ready)
    bool ready();
    /// Returns the number of submatches, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/size)
    size_type size();
    /// Returns a string representing the indicated sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/str)
    string_type str(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the end of the entire match of the regular expression and the end of the target sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/suffix)
    const_reference suffix();
    /// Exchanges the shared states of two match_results objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/swap)
    void swap(match_results& other);
  };
  /// std::regex_iterator is a read-only iterator that accesses the individual matches of a regular expression within the underlying character sequence. It meets the requirements of a LegacyForwardIterator, except that for dereferenceable values a and b with a == b, *a and *b will not be bound to the same object.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_iterator)
  class cregex_iterator {
  };
  /// std::regex_token_iterator is a read-only LegacyForwardIterator that accesses the individual sub-matches of every match of a regular expression within the underlying character sequence. It can also be used to access the parts of the sequence that were not matched by the given regular expression (e.g. as a tokenizer).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_token_iterator)
  class cregex_token_iterator {
  };
  /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
  class csub_match {
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const sub_match& m);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const string_type& s);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const value_type* c);
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto first;
    /// Returns the number of characters in the match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/length)
    difference_type length();
    /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
    extern auto matched;
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto second;
    /// Converts to an object of the underlying std::basic_string type.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/str)
    string_type str();
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(pair& other);
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(const pair& other);
  };
  /// The class template std::match_results holds a collection of character sequences that represent the result of a regular expression match.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results)
  class match_results {
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    iterator begin();
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    const_iterator cbegin();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    const_iterator cend();
    /// Checks whether the match was successful.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/empty)
    bool empty();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    iterator end();
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const char_type* fmt_first, const char_type* fmt_last, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    std::basic_string<char_type,ST,SA> format(const std::basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    string_type format(const char_type* fmt_s, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// Returns the allocator associated with the object.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/get_allocator)
    allocator_type get_allocator();
    /// Returns the length of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/length)
    difference_type length(size_type n = 0);
    /// Returns the maximum number of submatches the match_results type is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest number of submatches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/max_size)
    size_type max_size();
    /// Returns the position of the first character of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/position)
    difference_type position(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the start of the beginning of the target sequence and the start of the entire match of the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/prefix)
    const_reference prefix();
    /// Indicates if the match results are ready (valid) or not.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/ready)
    bool ready();
    /// Returns the number of submatches, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/size)
    size_type size();
    /// Returns a string representing the indicated sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/str)
    string_type str(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the end of the entire match of the regular expression and the end of the target sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/suffix)
    const_reference suffix();
    /// Exchanges the shared states of two match_results objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/swap)
    void swap(match_results& other);
  };
  /// The class template basic_regex provides a general framework for holding regular expressions.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex)
  class regex {
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const basic_regex& other);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(basic_regex&& other);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const CharT* s, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const CharT* ptr, std::size_t count, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const std::basic_string<CharT,ST,SA>& str, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(InputIt first, InputIt last, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(std::initializer_list<CharT> ilist, flag_type f = std::regex_constants::ECMAScript);
    /// Returns the regular expression syntax flags as set in the constructor or the last call to assign().
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/flags)
    flag_type flags();
    /// Returns the current locale associated with the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/getloc)
    locale_type getloc();
    /// Replaces the current locale with loc. The regular expression does not match any character sequence after the call.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/imbue)
    locale_type imbue(locale_type loc);
    /// Returns the number of marked sub-expressions (also known as capture groups) within the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/mark_count)
    unsigned mark_count();
    /// Exchanges the contents of two regular expressions.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/swap)
    void swap(basic_regex& other);
  };
  /// Defines the type of exception object thrown to report errors in the regular expressions library.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_error)
  class regex_error {
    /// Returns the std::regex_constants::error_type that was passed to the std::regex_error constructor.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_error/code)
    std::regex_constants::error_type code();
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// std::regex_iterator is a read-only iterator that accesses the individual matches of a regular expression within the underlying character sequence. It meets the requirements of a LegacyForwardIterator, except that for dereferenceable values a and b with a == b, *a and *b will not be bound to the same object.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_iterator)
  class regex_iterator {
  };
  /// Determines if the regular expression e matches the entire target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_match)
  bool regex_match(BidirIt first, BidirIt last, std::match_results<BidirIt, Alloc>& m, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if the regular expression e matches the entire target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_match)
  bool regex_match(BidirIt first, BidirIt last, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if the regular expression e matches the entire target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_match)
  bool regex_match(const CharT* str, std::match_results<const CharT*, Alloc>& m, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if the regular expression e matches the entire target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_match)
  bool regex_match(const CharT* str, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if the regular expression e matches the entire target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_match)
  bool regex_match(const std::basic_string<CharT, STraits, SAlloc>& s, std::match_results <typename std::basic_string<CharT, STraits, SAlloc>::const_iterator, Alloc>& m, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if the regular expression e matches the entire target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_match)
  bool regex_match(const std::basic_string<CharT, STraits, SAlloc>& s, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if the regular expression e matches the entire target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_match)
  bool regex_match(const std::basic_string<CharT, STraits, SAlloc>&&, std::match_results <typename std::basic_string<CharT, STraits, SAlloc>::const_iterator, Alloc>&, const std::basic_regex<CharT, Traits>&, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// regex_replace uses the regular expression re to perform substitution on the target character sequence:
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_replace)
  OutputIt regex_replace(OutputIt out, BidirIt first, BidirIt last, const std::basic_regex<CharT, Traits>& re, const std::basic_string<CharT, STraits, SAlloc>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// regex_replace uses the regular expression re to perform substitution on the target character sequence:
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_replace)
  OutputIt regex_replace(OutputIt out, BidirIt first, BidirIt last, const std::basic_regex<CharT, Traits>& re, const CharT* fmt, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// regex_replace uses the regular expression re to perform substitution on the target character sequence:
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_replace)
  std::basic_string<CharT, STraits, SAlloc> regex_replace(const std::basic_string<CharT, STraits, SAlloc>& str, const std::basic_regex<CharT, Traits>& re, const std::basic_string<CharT, FTraits, FAlloc>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// regex_replace uses the regular expression re to perform substitution on the target character sequence:
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_replace)
  std::basic_string<CharT, STraits, SAlloc> regex_replace(const std::basic_string<CharT, STraits, SAlloc>& str, const std::basic_regex<CharT, Traits>& re, const CharT* fmt, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// regex_replace uses the regular expression re to perform substitution on the target character sequence:
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_replace)
  std::basic_string<CharT> regex_replace(const CharT* s, const std::basic_regex<CharT, Traits>& re, const std::basic_string<CharT, STraits, SAlloc>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// regex_replace uses the regular expression re to perform substitution on the target character sequence:
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_replace)
  std::basic_string<CharT> regex_replace(const CharT* s, const std::basic_regex<CharT, Traits>& re, const CharT* fmt, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if there is a match between the regular expression e and some subsequence in the target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_search)
  bool regex_search(BidirIt first, BidirIt last, std::match_results<BidirIt, Alloc>& m, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if there is a match between the regular expression e and some subsequence in the target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_search)
  bool regex_search(BidirIt first, BidirIt last, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if there is a match between the regular expression e and some subsequence in the target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_search)
  bool regex_search(const CharT* str, std::match_results<const CharT*, Alloc>& m, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if there is a match between the regular expression e and some subsequence in the target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_search)
  bool regex_search(const CharT* str, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if there is a match between the regular expression e and some subsequence in the target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_search)
  bool regex_search(const std::basic_string<CharT, STraits, SAlloc>& s, std::match_results <typename std::basic_string<CharT, STraits, SAlloc>::const_iterator, Alloc>& m, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if there is a match between the regular expression e and some subsequence in the target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_search)
  bool regex_search(const std::basic_string<CharT, STraits, SAlloc>& s, const std::basic_regex<CharT, Traits>& e, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// Determines if there is a match between the regular expression e and some subsequence in the target character sequence. The detailed match result is stored in m (if present).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_search)
  bool regex_search(const std::basic_string<CharT, STraits, SAlloc>&&, std::match_results <typename std::basic_string<CharT, STraits, SAlloc>::const_iterator, Alloc>&, const std::basic_regex<CharT, Traits>&, std::regex_constants::match_flag_type flags = std::regex_constants::match_default);
  /// std::regex_token_iterator is a read-only LegacyForwardIterator that accesses the individual sub-matches of every match of a regular expression within the underlying character sequence. It can also be used to access the parts of the sequence that were not matched by the given regular expression (e.g. as a tokenizer).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_token_iterator)
  class regex_token_iterator {
  };
  /// The type trait template regex_traits supplies std::basic_regex with the set of types and functions necessary to operate on the type CharT.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits)
  class regex_traits {
    /// Returns the current locale of the traits object.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/getloc)
    locale_type getloc();
    /// Replaces the current locale with a copy of loc. If loc is different than the current locale, then all cached data is invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/imbue)
    locale_type imbue(locale_type loc);
    /// Determines whether the character c belongs to the character class identified by f, which, in turn, is a value returned by lookup_classname() or a bitwise OR of several such values.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/isctype)
    bool isctype(CharT c, char_class_type f);
    /// Calculates the length of a null-terminated character sequence, that is, the smallest i such that p[i] == 0.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/length)
    static std::size_t length(const char_type* p);
    /// If the character sequence [first, last) represents the name of a valid character class in the currently imbued locale (that is, the string between [: and :] in regular expressions), returns the implementation-defined value representing this character class. Otherwise, returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/lookup_classname)
    char_class_type lookup_classname(ForwardIt first, ForwardIt last, bool icase = false);
    /// If the character sequence [first, last) represents the name of a valid collating element in the currently imbued locale, returns the name of that collating element. Otherwise, returns an empty string.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/lookup_collatename)
    string_type lookup_collatename(ForwardIt first, ForwardIt last);
    /// Obtains the sort key for the character sequence [first, last), such that if a sort key compares less than another sort key with operator<, then the character sequence that produced the first sort key comes before the character sequence that produced the second sort key, in the currently imbued locale's collation order.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/transform)
    string_type transform(ForwardIt first, ForwardIt last);
    /// For the character sequence [first, last), obtains the primary sort key in the imbued locale's collating order, that is, the sort key that is based on the positions of the letters and collation units in the national alphabet, ignoring case, diacritics, variants, etc. 
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/transform_primary)
    string_type transform_primary(ForwardIt first, ForwardIt last);
    /// Obtains the comparison key for the character c, such that all characters that are equivalent to this character in the imbued locale produce the same key.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/translate)
    CharT translate(CharT c);
    /// Obtains the comparison key for the character c, such that all characters that are equivalent to this character in the imbued locale, ignoring the case differences, if any, produce the same key.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/translate_nocase)
    CharT translate_nocase(CharT c);
    /// Determines the value represented by the digit ch in the numeric base radix, given the currently imbued locale. This function is called by std::regex when processing Quantifiers such as {1} or {2,5}, Backreferences such as \1, and hexadecimal and Unicode character escapes.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_traits/value)
    int value(CharT ch, int radix);
  };
  /// The class template std::match_results holds a collection of character sequences that represent the result of a regular expression match.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results)
  class smatch {
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    iterator begin();
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    const_iterator cbegin();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    const_iterator cend();
    /// Checks whether the match was successful.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/empty)
    bool empty();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    iterator end();
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const char_type* fmt_first, const char_type* fmt_last, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    std::basic_string<char_type,ST,SA> format(const std::basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    string_type format(const char_type* fmt_s, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// Returns the allocator associated with the object.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/get_allocator)
    allocator_type get_allocator();
    /// Returns the length of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/length)
    difference_type length(size_type n = 0);
    /// Returns the maximum number of submatches the match_results type is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest number of submatches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/max_size)
    size_type max_size();
    /// Returns the position of the first character of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/position)
    difference_type position(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the start of the beginning of the target sequence and the start of the entire match of the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/prefix)
    const_reference prefix();
    /// Indicates if the match results are ready (valid) or not.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/ready)
    bool ready();
    /// Returns the number of submatches, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/size)
    size_type size();
    /// Returns a string representing the indicated sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/str)
    string_type str(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the end of the entire match of the regular expression and the end of the target sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/suffix)
    const_reference suffix();
    /// Exchanges the shared states of two match_results objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/swap)
    void swap(match_results& other);
  };
  /// std::regex_iterator is a read-only iterator that accesses the individual matches of a regular expression within the underlying character sequence. It meets the requirements of a LegacyForwardIterator, except that for dereferenceable values a and b with a == b, *a and *b will not be bound to the same object.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_iterator)
  class sregex_iterator {
  };
  /// std::regex_token_iterator is a read-only LegacyForwardIterator that accesses the individual sub-matches of every match of a regular expression within the underlying character sequence. It can also be used to access the parts of the sequence that were not matched by the given regular expression (e.g. as a tokenizer).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_token_iterator)
  class sregex_token_iterator {
  };
  /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
  class ssub_match {
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const sub_match& m);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const string_type& s);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const value_type* c);
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto first;
    /// Returns the number of characters in the match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/length)
    difference_type length();
    /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
    extern auto matched;
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto second;
    /// Converts to an object of the underlying std::basic_string type.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/str)
    string_type str();
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(pair& other);
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(const pair& other);
  };
  /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
  class sub_match {
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const sub_match& m);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const string_type& s);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const value_type* c);
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto first;
    /// Returns the number of characters in the match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/length)
    difference_type length();
    /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
    extern auto matched;
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto second;
    /// Converts to an object of the underlying std::basic_string type.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/str)
    string_type str();
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(pair& other);
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(const pair& other);
  };
  /// The class template std::match_results holds a collection of character sequences that represent the result of a regular expression match.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results)
  class wcmatch {
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    iterator begin();
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    const_iterator cbegin();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    const_iterator cend();
    /// Checks whether the match was successful.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/empty)
    bool empty();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    iterator end();
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const char_type* fmt_first, const char_type* fmt_last, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    std::basic_string<char_type,ST,SA> format(const std::basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    string_type format(const char_type* fmt_s, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// Returns the allocator associated with the object.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/get_allocator)
    allocator_type get_allocator();
    /// Returns the length of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/length)
    difference_type length(size_type n = 0);
    /// Returns the maximum number of submatches the match_results type is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest number of submatches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/max_size)
    size_type max_size();
    /// Returns the position of the first character of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/position)
    difference_type position(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the start of the beginning of the target sequence and the start of the entire match of the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/prefix)
    const_reference prefix();
    /// Indicates if the match results are ready (valid) or not.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/ready)
    bool ready();
    /// Returns the number of submatches, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/size)
    size_type size();
    /// Returns a string representing the indicated sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/str)
    string_type str(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the end of the entire match of the regular expression and the end of the target sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/suffix)
    const_reference suffix();
    /// Exchanges the shared states of two match_results objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/swap)
    void swap(match_results& other);
  };
  /// std::regex_iterator is a read-only iterator that accesses the individual matches of a regular expression within the underlying character sequence. It meets the requirements of a LegacyForwardIterator, except that for dereferenceable values a and b with a == b, *a and *b will not be bound to the same object.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_iterator)
  class wcregex_iterator {
  };
  /// std::regex_token_iterator is a read-only LegacyForwardIterator that accesses the individual sub-matches of every match of a regular expression within the underlying character sequence. It can also be used to access the parts of the sequence that were not matched by the given regular expression (e.g. as a tokenizer).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_token_iterator)
  class wcregex_token_iterator {
  };
  /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
  class wcsub_match {
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const sub_match& m);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const string_type& s);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const value_type* c);
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto first;
    /// Returns the number of characters in the match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/length)
    difference_type length();
    /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
    extern auto matched;
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto second;
    /// Converts to an object of the underlying std::basic_string type.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/str)
    string_type str();
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(pair& other);
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(const pair& other);
  };
  /// The class template basic_regex provides a general framework for holding regular expressions.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex)
  class wregex {
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const basic_regex& other);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(basic_regex&& other);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const CharT* s, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const CharT* ptr, std::size_t count, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(const std::basic_string<CharT,ST,SA>& str, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(InputIt first, InputIt last, flag_type f = std::regex_constants::ECMAScript);
    /// Assigns the contents to the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/assign)
    basic_regex& assign(std::initializer_list<CharT> ilist, flag_type f = std::regex_constants::ECMAScript);
    /// Returns the regular expression syntax flags as set in the constructor or the last call to assign().
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/flags)
    flag_type flags();
    /// Returns the current locale associated with the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/getloc)
    locale_type getloc();
    /// Replaces the current locale with loc. The regular expression does not match any character sequence after the call.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/imbue)
    locale_type imbue(locale_type loc);
    /// Returns the number of marked sub-expressions (also known as capture groups) within the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/mark_count)
    unsigned mark_count();
    /// Exchanges the contents of two regular expressions.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/basic_regex/swap)
    void swap(basic_regex& other);
  };
  /// The class template std::match_results holds a collection of character sequences that represent the result of a regular expression match.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results)
  class wsmatch {
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    iterator begin();
    /// Returns an iterator to the beginning of the list of sub-matches. If match was successful, the iterator will point to the entire matched expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/begin)
    const_iterator cbegin();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    const_iterator cend();
    /// Checks whether the match was successful.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/empty)
    bool empty();
    /// Returns an iterator to the end of the list of sub-matches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/end)
    iterator end();
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const char_type* fmt_first, const char_type* fmt_last, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    OutputIt format(OutputIt out, const basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    std::basic_string<char_type,ST,SA> format(const std::basic_string<char_type,ST,SA>& fmt, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// format outputs a format string, replacing any format specifiers or escape sequences in that string with match data from *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/format)
    string_type format(const char_type* fmt_s, std::regex_constants::match_flag_type flags = std::regex_constants::format_default);
    /// Returns the allocator associated with the object.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/get_allocator)
    allocator_type get_allocator();
    /// Returns the length of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/length)
    difference_type length(size_type n = 0);
    /// Returns the maximum number of submatches the match_results type is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest number of submatches.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/max_size)
    size_type max_size();
    /// Returns the position of the first character of the specified sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/position)
    difference_type position(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the start of the beginning of the target sequence and the start of the entire match of the regular expression.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/prefix)
    const_reference prefix();
    /// Indicates if the match results are ready (valid) or not.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/ready)
    bool ready();
    /// Returns the number of submatches, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/size)
    size_type size();
    /// Returns a string representing the indicated sub-match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/str)
    string_type str(size_type n = 0);
    /// Obtains a reference to the std::sub_match object representing the target sequence between the end of the entire match of the regular expression and the end of the target sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/suffix)
    const_reference suffix();
    /// Exchanges the shared states of two match_results objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/match_results/swap)
    void swap(match_results& other);
  };
  /// std::regex_iterator is a read-only iterator that accesses the individual matches of a regular expression within the underlying character sequence. It meets the requirements of a LegacyForwardIterator, except that for dereferenceable values a and b with a == b, *a and *b will not be bound to the same object.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_iterator)
  class wsregex_iterator {
  };
  /// std::regex_token_iterator is a read-only LegacyForwardIterator that accesses the individual sub-matches of every match of a regular expression within the underlying character sequence. It can also be used to access the parts of the sequence that were not matched by the given regular expression (e.g. as a tokenizer).
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/regex_token_iterator)
  class wsregex_token_iterator {
  };
  /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
  /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
  class wssub_match {
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const sub_match& m);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const string_type& s);
    /// Compares two sub_matches directly by comparing their underlying character sequences. Equivalent to str().compare(m.str()).
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/compare)
    int compare(const value_type* c);
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto first;
    /// Returns the number of characters in the match.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/length)
    difference_type length();
    /// The class template std::sub_match is used by the regular expression engine to denote sequences of characters matched by marked sub-expressions. A match is a [begin, end) pair within the target range matched by the regular expression, but with additional observer functions to enhance code clarity.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match)
    extern auto matched;
    /// std::pair is a class template that provides a way to store two heterogeneous objects as a single unit. A pair is a specific case of a std::tuple with two elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair)
    extern auto second;
    /// Converts to an object of the underlying std::basic_string type.
    /// [cppreference](https://en.cppreference.com/w/cpp/regex/sub_match/str)
    string_type str();
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(pair& other);
    /// Swaps first with other.first and second with other.second, as if by using std::swap; swap(first, other.first); swap(second, other.second);.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/pair/swap)
    void swap(const pair& other);
  };
}
/// Qualify names in `std::pmr` after including `<regex>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<regex>`.
  namespace pmr {
    /// Include `<regex>` to use `std::pmr::cmatch`.
    class cmatch;
    /// Include `<regex>` to use `std::pmr::match_results`.
    class match_results;
    /// Include `<regex>` to use `std::pmr::smatch`.
    class smatch;
    /// Include `<regex>` to use `std::pmr::wcmatch`.
    class wcmatch;
    /// Include `<regex>` to use `std::pmr::wsmatch`.
    class wsmatch;
  }
}
/// Qualify names in `std::regex_constants` after including `<regex>`.
namespace std {
  /// Qualify names in `std::regex_constants` after including `<regex>`.
  namespace regex_constants {
    /// Include `<regex>` to use `std::regex_constants::ECMAScript`.
    class ECMAScript;
    /// Include `<regex>` to use `std::regex_constants::awk`.
    class awk;
    /// Include `<regex>` to use `std::regex_constants::basic`.
    class basic;
    /// Include `<regex>` to use `std::regex_constants::collate`.
    class collate;
    /// Include `<regex>` to use `std::regex_constants::egrep`.
    class egrep;
    /// Include `<regex>` to use `std::regex_constants::error_backref`.
    class error_backref;
    /// Include `<regex>` to use `std::regex_constants::error_badbrace`.
    class error_badbrace;
    /// Include `<regex>` to use `std::regex_constants::error_badrepeat`.
    class error_badrepeat;
    /// Include `<regex>` to use `std::regex_constants::error_brace`.
    class error_brace;
    /// Include `<regex>` to use `std::regex_constants::error_brack`.
    class error_brack;
    /// Include `<regex>` to use `std::regex_constants::error_collate`.
    class error_collate;
    /// Include `<regex>` to use `std::regex_constants::error_complexity`.
    class error_complexity;
    /// Include `<regex>` to use `std::regex_constants::error_ctype`.
    class error_ctype;
    /// Include `<regex>` to use `std::regex_constants::error_escape`.
    class error_escape;
    /// Include `<regex>` to use `std::regex_constants::error_paren`.
    class error_paren;
    /// Include `<regex>` to use `std::regex_constants::error_range`.
    class error_range;
    /// Include `<regex>` to use `std::regex_constants::error_space`.
    class error_space;
    /// Include `<regex>` to use `std::regex_constants::error_stack`.
    class error_stack;
    /// Include `<regex>` to use `std::regex_constants::error_type`.
    class error_type;
    /// Include `<regex>` to use `std::regex_constants::extended`.
    class extended;
    /// Include `<regex>` to use `std::regex_constants::format_default`.
    class format_default;
    /// Include `<regex>` to use `std::regex_constants::format_first_only`.
    class format_first_only;
    /// Include `<regex>` to use `std::regex_constants::format_no_copy`.
    class format_no_copy;
    /// Include `<regex>` to use `std::regex_constants::format_sed`.
    class format_sed;
    /// Include `<regex>` to use `std::regex_constants::grep`.
    class grep;
    /// Include `<regex>` to use `std::regex_constants::icase`.
    class icase;
    /// Include `<regex>` to use `std::regex_constants::match_any`.
    class match_any;
    /// Include `<regex>` to use `std::regex_constants::match_continuous`.
    class match_continuous;
    /// Include `<regex>` to use `std::regex_constants::match_default`.
    class match_default;
    /// Include `<regex>` to use `std::regex_constants::match_flag_type`.
    class match_flag_type;
    /// Include `<regex>` to use `std::regex_constants::match_not_bol`.
    class match_not_bol;
    /// Include `<regex>` to use `std::regex_constants::match_not_bow`.
    class match_not_bow;
    /// Include `<regex>` to use `std::regex_constants::match_not_eol`.
    class match_not_eol;
    /// Include `<regex>` to use `std::regex_constants::match_not_eow`.
    class match_not_eow;
    /// Include `<regex>` to use `std::regex_constants::match_not_null`.
    class match_not_null;
    /// Include `<regex>` to use `std::regex_constants::match_prev_avail`.
    class match_prev_avail;
    /// Include `<regex>` to use `std::regex_constants::multiline`.
    class multiline;
    /// Include `<regex>` to use `std::regex_constants::nosubs`.
    class nosubs;
    /// Include `<regex>` to use `std::regex_constants::optimize`.
    class optimize;
    /// Include `<regex>` to use `std::regex_constants::syntax_option_type`.
    class syntax_option_type;
  }
}
