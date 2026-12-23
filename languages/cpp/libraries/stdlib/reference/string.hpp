/// Qualify names in `std` after including `<string>`.
namespace std {
  /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
  class basic_string {
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(size_type count, CharT ch);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(InputIt first, InputIt last);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(std::initializer_list<CharT> ilist);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(basic_string&& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(size_type count, CharT ch);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(InputIt first, InputIt last);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(std::initializer_list<CharT> ilist);
    /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
    CharT& at(size_type pos);
    /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
    CharT& back();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    iterator begin();
    /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
    const CharT* c_str();
    /// Returns the number of characters that the string has currently allocated space for.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
    size_type capacity();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    const_iterator cend();
    /// Removes all characters from the string as if by executing erase(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
    void clear();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
    const CharT* data();
    /// Checks if the string has no characters, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    iterator end();
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(std::basic_string_view<CharT, Traits> sv);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(const CharT* s);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    basic_string& erase(size_type index = 0, size_type count = npos);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const basic_string& str, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const StringViewLike& t, size_type pos = npos);
    /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
    CharT& front();
    /// Returns the allocator associated with the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
    allocator_type get_allocator();
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type length();
    /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
    size_type max_size();
    /// Removes the last character from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
    void pop_back();
    /// Appends the given character ch to the end of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
    void push_back(CharT ch);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    reverse_iterator rend();
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap = 0);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve();
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count);
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count, CharT ch);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const basic_string& str, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const StringViewLike& t, size_type pos = npos);
    /// Requests the removal of unused capacity.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
    void shrink_to_fit();
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type size();
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(std::basic_string_view<CharT,Traits> sv);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
    basic_string substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
    void swap(basic_string& other);
  };
  /// The char_traits class is a traits class template that abstracts basic character and string operations for a given character type. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits)
  class char_traits {
    /// Assigns c2 to c1, behaves identically to c1 = c2.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/assign)
    static void assign(char_type& c1, const char_type& c2);
    /// Assigns c2 to c1, behaves identically to c1 = c2.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/assign)
    static char_type* assign(char_type* ptr, std::size_t count, char_type c2);
    /// Compares the first count characters of the character strings s1 and s2. The comparison is done lexicographically.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/compare)
    static int compare(const char_type* s1, const char_type* s2, std::size_t count);
    /// Copies count characters from the character string pointed to by src to the character string pointed to by dest.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/copy)
    static char_type* copy(char_type* dest, const char_type* src, std::size_t count);
    /// Returns a value not equivalent to any valid value of type char_type.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/eof)
    static int_type eof();
    /// Compares two characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/cmp)
    static bool eq(char_type a, char_type b);
    /// Checks whether two values of type int_type are equal.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/eq_int_type)
    static bool eq_int_type(int_type c1, int_type c2);
    /// Searches for character ch within the first count characters of the sequence pointed to by ptr.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/find)
    static const char_type* find(const char_type* ptr, std::size_t count, const char_type& ch);
    /// Returns the length of the character sequence pointed to by s, that is, the position of the terminating null character (char_type()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/length)
    static std::size_t length(const char_type* s);
    /// Compares two characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/cmp)
    static bool lt(char_type a, char_type b);
    /// Copies count characters from the character string pointed to by src to the character string pointed to by dest.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/move)
    static char_type* move(char_type* dest, const char_type* src, std::size_t count);
    /// Given e, produces a suitable value that is not equivalent to eof.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/not_eof)
    static int_type not_eof(int_type e);
    /// Converts c to char_type. If there is no equivalent char_type value (such as when c is a copy of the eof() value), the result is unspecified.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/to_char_type)
    static char_type to_char_type(int_type c);
    /// Converts c to int_type.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/char_traits/to_int_type)
    static int_type to_int_type(char_type c);
  };
  /// getline reads characters from an input stream and places them into a string:
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/getline)
  std::basic_istream<CharT, Traits>& getline(std::basic_istream<CharT, Traits>& input, std::basic_string<CharT, Traits, Allocator>& str, CharT delim);
  /// getline reads characters from an input stream and places them into a string:
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/getline)
  std::basic_istream<CharT, Traits>& getline(std::basic_istream<CharT, Traits>&& input, std::basic_string<CharT, Traits, Allocator>& str, CharT delim);
  /// getline reads characters from an input stream and places them into a string:
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/getline)
  std::basic_istream<CharT, Traits>& getline(std::basic_istream<CharT, Traits>& input, std::basic_string<CharT, Traits, Allocator>& str);
  /// getline reads characters from an input stream and places them into a string:
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/getline)
  std::basic_istream<CharT, Traits>& getline(std::basic_istream<CharT, Traits>&& input, std::basic_string<CharT, Traits, Allocator>& str);
  /// Interprets a floating point value in a string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stof)
  double stod(const std::string& str, std::size_t* pos = nullptr);
  /// Interprets a floating point value in a string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stof)
  double stod(const std::wstring& str, std::size_t* pos = nullptr);
  /// Interprets a floating point value in a string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stof)
  float stof(const std::string& str, std::size_t* pos = nullptr);
  /// Interprets a floating point value in a string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stof)
  float stof(const std::wstring& str, std::size_t* pos = nullptr);
  /// Interprets a signed integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stol)
  int stoi(const std::string& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets a signed integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stol)
  int stoi(const std::wstring& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets a signed integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stol)
  long stol(const std::string& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets a signed integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stol)
  long stol(const std::wstring& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets a floating point value in a string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stof)
  long double stold(const std::string& str, std::size_t* pos = nullptr);
  /// Interprets a floating point value in a string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stof)
  long double stold(const std::wstring& str, std::size_t* pos = nullptr);
  /// Interprets a signed integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stol)
  long long stoll(const std::string& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets a signed integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stol)
  long long stoll(const std::wstring& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets an unsigned integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stoul)
  unsigned long stoul(const std::string& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets an unsigned integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stoul)
  unsigned long stoul(const std::wstring& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets an unsigned integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stoul)
  unsigned long long stoull(const std::string& str, std::size_t* pos = nullptr, int base = 10);
  /// Interprets an unsigned integer value in the string str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/stoul)
  unsigned long long stoull(const std::wstring& str, std::size_t* pos = nullptr, int base = 10);
  /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
  class string {
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(size_type count, CharT ch);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(InputIt first, InputIt last);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(std::initializer_list<CharT> ilist);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(basic_string&& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(size_type count, CharT ch);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(InputIt first, InputIt last);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(std::initializer_list<CharT> ilist);
    /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
    CharT& at(size_type pos);
    /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
    CharT& back();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    iterator begin();
    /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
    const CharT* c_str();
    /// Returns the number of characters that the string has currently allocated space for.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
    size_type capacity();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    const_iterator cend();
    /// Removes all characters from the string as if by executing erase(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
    void clear();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
    const CharT* data();
    /// Checks if the string has no characters, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    iterator end();
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(std::basic_string_view<CharT, Traits> sv);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(const CharT* s);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    basic_string& erase(size_type index = 0, size_type count = npos);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const basic_string& str, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const StringViewLike& t, size_type pos = npos);
    /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
    CharT& front();
    /// Returns the allocator associated with the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
    allocator_type get_allocator();
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type length();
    /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
    size_type max_size();
    /// Removes the last character from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
    void pop_back();
    /// Appends the given character ch to the end of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
    void push_back(CharT ch);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    reverse_iterator rend();
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap = 0);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve();
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count);
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count, CharT ch);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const basic_string& str, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const StringViewLike& t, size_type pos = npos);
    /// Requests the removal of unused capacity.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
    void shrink_to_fit();
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type size();
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(std::basic_string_view<CharT,Traits> sv);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
    basic_string substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
    void swap(basic_string& other);
  };
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(int value);
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(long value);
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(long long value);
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(unsigned value);
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(unsigned long value);
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(unsigned long long value);
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(float value);
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(double value);
  /// Converts a numeric value to std::string.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_string)
  std::string to_string(long double value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(int value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(long value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(long long value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(unsigned value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(unsigned long value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(unsigned long long value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(float value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(double value);
  /// Converts a numeric value to std::wstring.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/to_wstring)
  std::wstring to_wstring(long double value);
  /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
  class u16string {
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(size_type count, CharT ch);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(InputIt first, InputIt last);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(std::initializer_list<CharT> ilist);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(basic_string&& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(size_type count, CharT ch);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(InputIt first, InputIt last);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(std::initializer_list<CharT> ilist);
    /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
    CharT& at(size_type pos);
    /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
    CharT& back();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    iterator begin();
    /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
    const CharT* c_str();
    /// Returns the number of characters that the string has currently allocated space for.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
    size_type capacity();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    const_iterator cend();
    /// Removes all characters from the string as if by executing erase(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
    void clear();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
    const CharT* data();
    /// Checks if the string has no characters, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    iterator end();
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(std::basic_string_view<CharT, Traits> sv);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(const CharT* s);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    basic_string& erase(size_type index = 0, size_type count = npos);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const basic_string& str, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const StringViewLike& t, size_type pos = npos);
    /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
    CharT& front();
    /// Returns the allocator associated with the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
    allocator_type get_allocator();
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type length();
    /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
    size_type max_size();
    /// Removes the last character from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
    void pop_back();
    /// Appends the given character ch to the end of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
    void push_back(CharT ch);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    reverse_iterator rend();
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap = 0);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve();
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count);
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count, CharT ch);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const basic_string& str, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const StringViewLike& t, size_type pos = npos);
    /// Requests the removal of unused capacity.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
    void shrink_to_fit();
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type size();
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(std::basic_string_view<CharT,Traits> sv);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
    basic_string substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
    void swap(basic_string& other);
  };
  /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
  class u32string {
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(size_type count, CharT ch);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(InputIt first, InputIt last);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(std::initializer_list<CharT> ilist);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(basic_string&& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(size_type count, CharT ch);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(InputIt first, InputIt last);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(std::initializer_list<CharT> ilist);
    /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
    CharT& at(size_type pos);
    /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
    CharT& back();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    iterator begin();
    /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
    const CharT* c_str();
    /// Returns the number of characters that the string has currently allocated space for.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
    size_type capacity();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    const_iterator cend();
    /// Removes all characters from the string as if by executing erase(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
    void clear();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
    const CharT* data();
    /// Checks if the string has no characters, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    iterator end();
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(std::basic_string_view<CharT, Traits> sv);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(const CharT* s);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    basic_string& erase(size_type index = 0, size_type count = npos);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const basic_string& str, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const StringViewLike& t, size_type pos = npos);
    /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
    CharT& front();
    /// Returns the allocator associated with the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
    allocator_type get_allocator();
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type length();
    /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
    size_type max_size();
    /// Removes the last character from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
    void pop_back();
    /// Appends the given character ch to the end of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
    void push_back(CharT ch);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    reverse_iterator rend();
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap = 0);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve();
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count);
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count, CharT ch);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const basic_string& str, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const StringViewLike& t, size_type pos = npos);
    /// Requests the removal of unused capacity.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
    void shrink_to_fit();
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type size();
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(std::basic_string_view<CharT,Traits> sv);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
    basic_string substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
    void swap(basic_string& other);
  };
  /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
  class u8string {
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(size_type count, CharT ch);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(InputIt first, InputIt last);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(std::initializer_list<CharT> ilist);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(basic_string&& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(size_type count, CharT ch);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(InputIt first, InputIt last);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(std::initializer_list<CharT> ilist);
    /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
    CharT& at(size_type pos);
    /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
    CharT& back();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    iterator begin();
    /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
    const CharT* c_str();
    /// Returns the number of characters that the string has currently allocated space for.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
    size_type capacity();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    const_iterator cend();
    /// Removes all characters from the string as if by executing erase(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
    void clear();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
    const CharT* data();
    /// Checks if the string has no characters, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    iterator end();
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(std::basic_string_view<CharT, Traits> sv);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(const CharT* s);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    basic_string& erase(size_type index = 0, size_type count = npos);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const basic_string& str, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const StringViewLike& t, size_type pos = npos);
    /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
    CharT& front();
    /// Returns the allocator associated with the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
    allocator_type get_allocator();
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type length();
    /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
    size_type max_size();
    /// Removes the last character from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
    void pop_back();
    /// Appends the given character ch to the end of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
    void push_back(CharT ch);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    reverse_iterator rend();
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap = 0);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve();
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count);
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count, CharT ch);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const basic_string& str, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const StringViewLike& t, size_type pos = npos);
    /// Requests the removal of unused capacity.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
    void shrink_to_fit();
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type size();
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(std::basic_string_view<CharT,Traits> sv);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
    basic_string substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
    void swap(basic_string& other);
  };
  /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
  class wstring {
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(size_type count, CharT ch);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const CharT* s);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const SV& t, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(InputIt first, InputIt last);
    /// Appends additional characters to the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
    basic_string& append(std::initializer_list<CharT> ilist);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(basic_string&& str);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(size_type count, CharT ch);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const CharT* s);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const SV& t, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(InputIt first, InputIt last);
    /// Replaces the contents of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
    basic_string& assign(std::initializer_list<CharT> ilist);
    /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
    CharT& at(size_type pos);
    /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
    CharT& back();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    iterator begin();
    /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
    const CharT* c_str();
    /// Returns the number of characters that the string has currently allocated space for.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
    size_type capacity();
    /// Returns an iterator to the first character of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
    const_iterator cbegin();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    const_iterator cend();
    /// Removes all characters from the string as if by executing erase(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
    void clear();
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t);
    /// Compares two character sequences.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
    int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
    size_type copy(CharT* dest, size_type count, size_type pos = 0);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
    const CharT* data();
    /// Checks if the string has no characters, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
    bool empty();
    /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
    iterator end();
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(std::basic_string_view<CharT, Traits> sv);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(CharT ch);
    /// Checks if the string ends with the given suffix. The suffix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
    bool ends_with(const CharT* s);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    basic_string& erase(size_type index = 0, size_type count = npos);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator position);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified characters from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const basic_string& str, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos, size_type count);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const CharT* s, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(CharT ch, size_type pos = 0);
    /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
    size_type find(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
    size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const basic_string& str, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos, size_type count);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const CharT* s, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(CharT ch, size_type pos = 0);
    /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
    size_type find_first_of(const StringViewLike& t, size_type pos = 0);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
    size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const basic_string& str, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos, size_type count);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const CharT* s, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(CharT ch, size_type pos = npos);
    /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
    size_type find_last_of(const StringViewLike& t, size_type pos = npos);
    /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
    CharT& front();
    /// Returns the allocator associated with the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
    allocator_type get_allocator();
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const CharT* s, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, size_type count, CharT ch);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    void insert(iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t);
    /// Inserts characters into the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
    basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type length();
    /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
    size_type max_size();
    /// Removes the last character from the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
    void pop_back();
    /// Appends the given character ch to the end of the string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
    void push_back(CharT ch);
    /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
    reverse_iterator rend();
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
    /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
    basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap = 0);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve(size_type new_cap);
    /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
    void reserve();
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count);
    /// Resizes the string to contain count characters.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
    void resize(size_type count, CharT ch);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const basic_string& str, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos, size_type count);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const CharT* s, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(CharT ch, size_type pos = npos);
    /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
    size_type rfind(const StringViewLike& t, size_type pos = npos);
    /// Requests the removal of unused capacity.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
    void shrink_to_fit();
    /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
    size_type size();
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(std::basic_string_view<CharT,Traits> sv);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(CharT ch);
    /// Checks if the string begins with the given prefix. The prefix may be one of the following:
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
    bool starts_with(const CharT* s);
    /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
    basic_string substr(size_type pos = 0, size_type count = npos);
    /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
    void swap(basic_string& other);
  };
}
/// Qualify names in `std::pmr` after including `<string>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<string>`.
  namespace pmr {
    /// Include `<string>` to use `std::pmr::basic_string`.
    class basic_string;
    /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
    class string {
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(size_type count, CharT ch);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(InputIt first, InputIt last);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(std::initializer_list<CharT> ilist);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(basic_string&& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(size_type count, CharT ch);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(InputIt first, InputIt last);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(std::initializer_list<CharT> ilist);
      /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
      CharT& at(size_type pos);
      /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
      CharT& back();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      iterator begin();
      /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
      const CharT* c_str();
      /// Returns the number of characters that the string has currently allocated space for.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
      size_type capacity();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      const_iterator cbegin();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      const_iterator cend();
      /// Removes all characters from the string as if by executing erase(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
      void clear();
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
      size_type copy(CharT* dest, size_type count, size_type pos = 0);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      const_reverse_iterator crend();
      /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
      const CharT* data();
      /// Checks if the string has no characters, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
      bool empty();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      iterator end();
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(std::basic_string_view<CharT, Traits> sv);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(CharT ch);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(const CharT* s);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      basic_string& erase(size_type index = 0, size_type count = npos);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const basic_string& str, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos, size_type count);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(CharT ch, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const StringViewLike& t, size_type pos = npos);
      /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
      CharT& front();
      /// Returns the allocator associated with the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
      allocator_type get_allocator();
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type length();
      /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
      size_type max_size();
      /// Removes the last character from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
      void pop_back();
      /// Appends the given character ch to the end of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
      void push_back(CharT ch);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      reverse_iterator rend();
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap = 0);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve();
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count);
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count, CharT ch);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const basic_string& str, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos, size_type count);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(CharT ch, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const StringViewLike& t, size_type pos = npos);
      /// Requests the removal of unused capacity.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
      void shrink_to_fit();
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type size();
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(std::basic_string_view<CharT,Traits> sv);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(CharT ch);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(const CharT* s);
      /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
      basic_string substr(size_type pos = 0, size_type count = npos);
      /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
      void swap(basic_string& other);
    };
    /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
    class u16string {
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(size_type count, CharT ch);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(InputIt first, InputIt last);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(std::initializer_list<CharT> ilist);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(basic_string&& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(size_type count, CharT ch);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(InputIt first, InputIt last);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(std::initializer_list<CharT> ilist);
      /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
      CharT& at(size_type pos);
      /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
      CharT& back();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      iterator begin();
      /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
      const CharT* c_str();
      /// Returns the number of characters that the string has currently allocated space for.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
      size_type capacity();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      const_iterator cbegin();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      const_iterator cend();
      /// Removes all characters from the string as if by executing erase(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
      void clear();
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
      size_type copy(CharT* dest, size_type count, size_type pos = 0);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      const_reverse_iterator crend();
      /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
      const CharT* data();
      /// Checks if the string has no characters, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
      bool empty();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      iterator end();
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(std::basic_string_view<CharT, Traits> sv);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(CharT ch);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(const CharT* s);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      basic_string& erase(size_type index = 0, size_type count = npos);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const basic_string& str, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos, size_type count);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(CharT ch, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const StringViewLike& t, size_type pos = npos);
      /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
      CharT& front();
      /// Returns the allocator associated with the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
      allocator_type get_allocator();
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type length();
      /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
      size_type max_size();
      /// Removes the last character from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
      void pop_back();
      /// Appends the given character ch to the end of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
      void push_back(CharT ch);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      reverse_iterator rend();
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap = 0);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve();
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count);
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count, CharT ch);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const basic_string& str, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos, size_type count);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(CharT ch, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const StringViewLike& t, size_type pos = npos);
      /// Requests the removal of unused capacity.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
      void shrink_to_fit();
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type size();
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(std::basic_string_view<CharT,Traits> sv);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(CharT ch);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(const CharT* s);
      /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
      basic_string substr(size_type pos = 0, size_type count = npos);
      /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
      void swap(basic_string& other);
    };
    /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
    class u32string {
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(size_type count, CharT ch);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(InputIt first, InputIt last);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(std::initializer_list<CharT> ilist);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(basic_string&& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(size_type count, CharT ch);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(InputIt first, InputIt last);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(std::initializer_list<CharT> ilist);
      /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
      CharT& at(size_type pos);
      /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
      CharT& back();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      iterator begin();
      /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
      const CharT* c_str();
      /// Returns the number of characters that the string has currently allocated space for.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
      size_type capacity();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      const_iterator cbegin();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      const_iterator cend();
      /// Removes all characters from the string as if by executing erase(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
      void clear();
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
      size_type copy(CharT* dest, size_type count, size_type pos = 0);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      const_reverse_iterator crend();
      /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
      const CharT* data();
      /// Checks if the string has no characters, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
      bool empty();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      iterator end();
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(std::basic_string_view<CharT, Traits> sv);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(CharT ch);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(const CharT* s);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      basic_string& erase(size_type index = 0, size_type count = npos);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const basic_string& str, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos, size_type count);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(CharT ch, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const StringViewLike& t, size_type pos = npos);
      /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
      CharT& front();
      /// Returns the allocator associated with the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
      allocator_type get_allocator();
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type length();
      /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
      size_type max_size();
      /// Removes the last character from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
      void pop_back();
      /// Appends the given character ch to the end of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
      void push_back(CharT ch);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      reverse_iterator rend();
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap = 0);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve();
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count);
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count, CharT ch);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const basic_string& str, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos, size_type count);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(CharT ch, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const StringViewLike& t, size_type pos = npos);
      /// Requests the removal of unused capacity.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
      void shrink_to_fit();
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type size();
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(std::basic_string_view<CharT,Traits> sv);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(CharT ch);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(const CharT* s);
      /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
      basic_string substr(size_type pos = 0, size_type count = npos);
      /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
      void swap(basic_string& other);
    };
    /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
    class u8string {
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(size_type count, CharT ch);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(InputIt first, InputIt last);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(std::initializer_list<CharT> ilist);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(basic_string&& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(size_type count, CharT ch);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(InputIt first, InputIt last);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(std::initializer_list<CharT> ilist);
      /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
      CharT& at(size_type pos);
      /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
      CharT& back();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      iterator begin();
      /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
      const CharT* c_str();
      /// Returns the number of characters that the string has currently allocated space for.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
      size_type capacity();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      const_iterator cbegin();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      const_iterator cend();
      /// Removes all characters from the string as if by executing erase(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
      void clear();
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
      size_type copy(CharT* dest, size_type count, size_type pos = 0);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      const_reverse_iterator crend();
      /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
      const CharT* data();
      /// Checks if the string has no characters, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
      bool empty();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      iterator end();
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(std::basic_string_view<CharT, Traits> sv);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(CharT ch);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(const CharT* s);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      basic_string& erase(size_type index = 0, size_type count = npos);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const basic_string& str, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos, size_type count);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(CharT ch, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const StringViewLike& t, size_type pos = npos);
      /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
      CharT& front();
      /// Returns the allocator associated with the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
      allocator_type get_allocator();
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type length();
      /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
      size_type max_size();
      /// Removes the last character from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
      void pop_back();
      /// Appends the given character ch to the end of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
      void push_back(CharT ch);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      reverse_iterator rend();
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap = 0);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve();
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count);
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count, CharT ch);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const basic_string& str, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos, size_type count);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(CharT ch, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const StringViewLike& t, size_type pos = npos);
      /// Requests the removal of unused capacity.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
      void shrink_to_fit();
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type size();
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(std::basic_string_view<CharT,Traits> sv);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(CharT ch);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(const CharT* s);
      /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
      basic_string substr(size_type pos = 0, size_type count = npos);
      /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
      void swap(basic_string& other);
    };
    /// The class template basic_string stores and manipulates sequences of character-like objects, which are non-array objects of TrivialType and StandardLayoutType. 
    /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string)
    class wstring {
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(size_type count, CharT ch);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const CharT* s);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const SV& t, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(const basic_string& str, size_type pos, size_type count = npos);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(InputIt first, InputIt last);
      /// Appends additional characters to the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/append)
      basic_string& append(std::initializer_list<CharT> ilist);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(basic_string&& str);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(size_type count, CharT ch);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const CharT* s);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const SV& t, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(const basic_string& str, size_type pos, size_type count = npos);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(InputIt first, InputIt last);
      /// Replaces the contents of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/assign)
      basic_string& assign(std::initializer_list<CharT> ilist);
      /// Returns a reference to the character at specified location pos. Bounds checking is performed, exception of type std::out_of_range will be thrown on invalid access.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/at)
      CharT& at(size_type pos);
      /// Returns reference to the last character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/back)
      CharT& back();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      iterator begin();
      /// Returns a pointer to a null-terminated character array with data equivalent to those stored in the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/c_str)
      const CharT* c_str();
      /// Returns the number of characters that the string has currently allocated space for.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/capacity)
      size_type capacity();
      /// Returns an iterator to the first character of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/begin)
      const_iterator cbegin();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      const_iterator cend();
      /// Removes all characters from the string as if by executing erase(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/clear)
      void clear();
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const CharT* s, size_type count2);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t);
      /// Compares two character sequences.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/compare)
      int compare(size_type pos1, size_type count1, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Copies a substring [pos, pos + count) to character string pointed to by dest. If the requested substring lasts past the end of the string, or if count == npos, the copied substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/copy)
      size_type copy(CharT* dest, size_type count, size_type pos = 0);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      const_reverse_iterator crend();
      /// Returns a pointer to the underlying array serving as character storage. The pointer is such that the range
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/data)
      const CharT* data();
      /// Checks if the string has no characters, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/empty)
      bool empty();
      /// Returns an iterator to the character following the last character of the string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/end)
      iterator end();
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(std::basic_string_view<CharT, Traits> sv);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(CharT ch);
      /// Checks if the string ends with the given suffix. The suffix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/ends_with)
      bool ends_with(const CharT* s);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      basic_string& erase(size_type index = 0, size_type count = npos);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator position);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified characters from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const basic_string& str, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos, size_type count);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const CharT* s, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(CharT ch, size_type pos = 0);
      /// Finds the first substring equal to the given character sequence. Search begins at pos, i.e. the found substring must not begin in a position preceding pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find)
      size_type find(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to none of the characters in the given character sequence. The search considers only the range [pos, size()). If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_not_of)
      size_type find_first_not_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const basic_string& str, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos, size_type count);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const CharT* s, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(CharT ch, size_type pos = 0);
      /// Finds the first character equal to one of the characters in the given character sequence. The search considers only the range [pos, size()). If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_first_of)
      size_type find_first_of(const StringViewLike& t, size_type pos = 0);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to none of the characters in the given character sequence. The search considers only the range [​0​, pos]. If all characters in the range can be found in the given character sequence, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_not_of)
      size_type find_last_not_of(const StringViewLike& t, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const basic_string& str, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos, size_type count);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const CharT* s, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(CharT ch, size_type pos = npos);
      /// Finds the last character equal to one of characters in the given character sequence. The exact search algorithm is not specified. The search considers only the range [​0​, pos]. If none of the characters in the given character sequence is present in the range, npos will be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/find_last_of)
      size_type find_last_of(const StringViewLike& t, size_type pos = npos);
      /// Returns reference to the first character in the string. The behavior is undefined if empty() is true.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/front)
      CharT& front();
      /// Returns the allocator associated with the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/get_allocator)
      allocator_type get_allocator();
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const CharT* s, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const basic_string& str, size_type s_index, size_type count = npos);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, size_type count, CharT ch);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      void insert(iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, InputIt first, InputIt last);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      iterator insert(const_iterator pos, std::initializer_list<CharT> ilist);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t);
      /// Inserts characters into the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/insert)
      basic_string& insert(size_type index, const StringViewLike& t, size_type t_index, size_type count = npos);
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type length();
      /// Returns the maximum number of elements the string is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/max_size)
      size_type max_size();
      /// Removes the last character from the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/pop_back)
      void pop_back();
      /// Appends the given character ch to the end of the string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/push_back)
      void push_back(CharT ch);
      /// Returns a reverse iterator to the first character of the reversed string. It corresponds to the last character of the non-reversed string.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the character following the last character of the reversed string. It corresponds to the character preceding the first character of the non-reversed string. This character acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rend)
      reverse_iterator rend();
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const basic_string& str);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const basic_string& str, size_type pos2, size_type count2 = npos);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr, size_type count2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const CharT* cstr);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, size_type count2, CharT ch);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, InputIt first2, InputIt last2);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, std::initializer_list<CharT> ilist);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(const_iterator first, const_iterator last, const StringViewLike& t);
      /// Replaces the characters in the range [begin() + pos, begin() + std::min(pos + count, size())) or [first, last) with given characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/replace)
      basic_string& replace(size_type pos, size_type count, const StringViewLike& t, size_type pos2, size_type count2 = npos);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap = 0);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve(size_type new_cap);
      /// Informs a std::basic_string object of a planned change in size, so that it can manage the storage allocation appropriately. 
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/reserve)
      void reserve();
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count);
      /// Resizes the string to contain count characters.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/resize)
      void resize(size_type count, CharT ch);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const basic_string& str, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos, size_type count);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const CharT* s, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(CharT ch, size_type pos = npos);
      /// Finds the last substring that is equal to the given character sequence. The search begins at pos and proceeds from right to left (thus, the found substring, if any, cannot begin in a position following pos). If npos or any value not smaller than size() - 1 is passed as pos, the whole string will be searched.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/rfind)
      size_type rfind(const StringViewLike& t, size_type pos = npos);
      /// Requests the removal of unused capacity.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/shrink_to_fit)
      void shrink_to_fit();
      /// Returns the number of CharT elements in the string, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/size)
      size_type size();
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(std::basic_string_view<CharT,Traits> sv);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(CharT ch);
      /// Checks if the string begins with the given prefix. The prefix may be one of the following:
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/starts_with)
      bool starts_with(const CharT* s);
      /// Returns a substring [pos, pos + count). If the requested substring extends past the end of the string, i.e. the count is greater than size() - pos (e.g. if count == npos), the returned substring is [pos, size()).
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/substr)
      basic_string substr(size_type pos = 0, size_type count = npos);
      /// Exchanges the contents of the string with those of other. All iterators and references may be invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/string/basic_string/swap)
      void swap(basic_string& other);
    };
  }
}
