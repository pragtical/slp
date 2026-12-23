/// Qualify names in `std` after including `<string_view>`.
namespace std {
  /// The class template basic_string_view describes an object that can refer to a constant contiguous sequence of CharT with the first element of the sequence at position zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view)
  class basic_string_view {
    /// Returns a const reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/at)
    const_reference at(size_type pos);
    /// Returns reference to the last character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/back)
    const_reference back();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator begin();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator cend();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Copies the substring [pos, pos + rcount) to the character array pointed to by dest, where rcount is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying character array. The pointer is such that the range [data(), data() + size()) is valid and the values in it correspond to the values of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/data)
    const_pointer data();
    /// Checks if the view has no characters, i.e. whether size() == ​0​.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator end();
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(basic_string_view sv);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(const CharT* s);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(basic_string_view v, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Returns reference to the first character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/front)
    const_reference front();
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type length();
    /// The largest possible number of char-like objects that can be referred to by a basic_string_view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/max_size)
    size_type max_size();
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator rbegin();
    /// Moves the start of the view forward by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_prefix)
    void remove_prefix(size_type n);
    /// Moves the end of the view back by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_suffix)
    void remove_suffix(size_type n);
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator rend();
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(basic_string_view v, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type size();
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(basic_string_view sv);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a view of the substring [pos, pos + rlen), where rlen is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/substr)
    basic_string_view substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the view with that of v.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/swap)
    void swap(basic_string_view& v);
  };
  /// The class template basic_string_view describes an object that can refer to a constant contiguous sequence of CharT with the first element of the sequence at position zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view)
  class string_view {
    /// Returns a const reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/at)
    const_reference at(size_type pos);
    /// Returns reference to the last character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/back)
    const_reference back();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator begin();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator cend();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Copies the substring [pos, pos + rcount) to the character array pointed to by dest, where rcount is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying character array. The pointer is such that the range [data(), data() + size()) is valid and the values in it correspond to the values of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/data)
    const_pointer data();
    /// Checks if the view has no characters, i.e. whether size() == ​0​.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator end();
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(basic_string_view sv);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(const CharT* s);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(basic_string_view v, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Returns reference to the first character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/front)
    const_reference front();
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type length();
    /// The largest possible number of char-like objects that can be referred to by a basic_string_view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/max_size)
    size_type max_size();
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator rbegin();
    /// Moves the start of the view forward by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_prefix)
    void remove_prefix(size_type n);
    /// Moves the end of the view back by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_suffix)
    void remove_suffix(size_type n);
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator rend();
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(basic_string_view v, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type size();
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(basic_string_view sv);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a view of the substring [pos, pos + rlen), where rlen is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/substr)
    basic_string_view substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the view with that of v.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/swap)
    void swap(basic_string_view& v);
  };
  /// The class template basic_string_view describes an object that can refer to a constant contiguous sequence of CharT with the first element of the sequence at position zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view)
  class u16string_view {
    /// Returns a const reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/at)
    const_reference at(size_type pos);
    /// Returns reference to the last character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/back)
    const_reference back();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator begin();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator cend();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Copies the substring [pos, pos + rcount) to the character array pointed to by dest, where rcount is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying character array. The pointer is such that the range [data(), data() + size()) is valid and the values in it correspond to the values of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/data)
    const_pointer data();
    /// Checks if the view has no characters, i.e. whether size() == ​0​.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator end();
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(basic_string_view sv);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(const CharT* s);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(basic_string_view v, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Returns reference to the first character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/front)
    const_reference front();
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type length();
    /// The largest possible number of char-like objects that can be referred to by a basic_string_view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/max_size)
    size_type max_size();
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator rbegin();
    /// Moves the start of the view forward by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_prefix)
    void remove_prefix(size_type n);
    /// Moves the end of the view back by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_suffix)
    void remove_suffix(size_type n);
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator rend();
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(basic_string_view v, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type size();
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(basic_string_view sv);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a view of the substring [pos, pos + rlen), where rlen is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/substr)
    basic_string_view substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the view with that of v.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/swap)
    void swap(basic_string_view& v);
  };
  /// The class template basic_string_view describes an object that can refer to a constant contiguous sequence of CharT with the first element of the sequence at position zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view)
  class u32string_view {
    /// Returns a const reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/at)
    const_reference at(size_type pos);
    /// Returns reference to the last character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/back)
    const_reference back();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator begin();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator cend();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Copies the substring [pos, pos + rcount) to the character array pointed to by dest, where rcount is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying character array. The pointer is such that the range [data(), data() + size()) is valid and the values in it correspond to the values of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/data)
    const_pointer data();
    /// Checks if the view has no characters, i.e. whether size() == ​0​.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator end();
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(basic_string_view sv);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(const CharT* s);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(basic_string_view v, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Returns reference to the first character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/front)
    const_reference front();
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type length();
    /// The largest possible number of char-like objects that can be referred to by a basic_string_view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/max_size)
    size_type max_size();
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator rbegin();
    /// Moves the start of the view forward by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_prefix)
    void remove_prefix(size_type n);
    /// Moves the end of the view back by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_suffix)
    void remove_suffix(size_type n);
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator rend();
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(basic_string_view v, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type size();
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(basic_string_view sv);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a view of the substring [pos, pos + rlen), where rlen is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/substr)
    basic_string_view substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the view with that of v.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/swap)
    void swap(basic_string_view& v);
  };
  /// The class template basic_string_view describes an object that can refer to a constant contiguous sequence of CharT with the first element of the sequence at position zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view)
  class u8string_view {
    /// Returns a const reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/at)
    const_reference at(size_type pos);
    /// Returns reference to the last character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/back)
    const_reference back();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator begin();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator cend();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Copies the substring [pos, pos + rcount) to the character array pointed to by dest, where rcount is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying character array. The pointer is such that the range [data(), data() + size()) is valid and the values in it correspond to the values of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/data)
    const_pointer data();
    /// Checks if the view has no characters, i.e. whether size() == ​0​.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator end();
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(basic_string_view sv);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(const CharT* s);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(basic_string_view v, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Returns reference to the first character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/front)
    const_reference front();
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type length();
    /// The largest possible number of char-like objects that can be referred to by a basic_string_view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/max_size)
    size_type max_size();
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator rbegin();
    /// Moves the start of the view forward by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_prefix)
    void remove_prefix(size_type n);
    /// Moves the end of the view back by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_suffix)
    void remove_suffix(size_type n);
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator rend();
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(basic_string_view v, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type size();
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(basic_string_view sv);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a view of the substring [pos, pos + rlen), where rlen is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/substr)
    basic_string_view substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the view with that of v.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/swap)
    void swap(basic_string_view& v);
  };
  /// The class template basic_string_view describes an object that can refer to a constant contiguous sequence of CharT with the first element of the sequence at position zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view)
  class wstring_view {
    /// Returns a const reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/at)
    const_reference at(size_type pos);
    /// Returns reference to the last character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/back)
    const_reference back();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator begin();
    /// Returns an iterator to the first character of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator cend();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, basic_string_view v, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Copies the substring [pos, pos + rcount) to the character array pointed to by dest, where rcount is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying character array. The pointer is such that the range [data(), data() + size()) is valid and the values in it correspond to the values of the view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/data)
    const_pointer data();
    /// Checks if the view has no characters, i.e. whether size() == ​0​.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/end)
    const_iterator end();
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(basic_string_view sv);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string view ends with the given suffix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/ends_with)
    bool ends_with(const CharT* s);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(basic_string_view v, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character not equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(basic_string_view v, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to any of the characters in the given character sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character not equal to any of the characters in the given character sequence. The search considers only the interval [​0​, pos].
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(basic_string_view v, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. Exact search algorithm is not specified. The search considers only the interval [​0​, pos]. If the character is not present in the interval, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Returns reference to the first character in the view. The behavior is undefined if empty() == true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/front)
    const_reference front();
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type length();
    /// The largest possible number of char-like objects that can be referred to by a basic_string_view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/max_size)
    size_type max_size();
    /// Returns a reverse iterator to the first character of the reversed view. It corresponds to the last character of the non-reversed view.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rbegin)
    const_reverse_iterator rbegin();
    /// Moves the start of the view forward by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_prefix)
    void remove_prefix(size_type n);
    /// Moves the end of the view back by n characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/remove_suffix)
    void remove_suffix(size_type n);
    /// Returns a reverse iterator to the character following the last character of the reversed view. It corresponds to the character preceding the first character of the non-reversed view. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rend)
    const_reverse_iterator rend();
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(basic_string_view v, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Returns the number of CharT elements in the view, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/size)
    size_type size();
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(basic_string_view sv);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string view begins with the given prefix, where
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a view of the substring [pos, pos + rlen), where rlen is the smaller of count and size() - pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/substr)
    basic_string_view substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the view with that of v.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string_view/swap)
    void swap(basic_string_view& v);
  };
}
