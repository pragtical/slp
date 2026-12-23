/// Qualify names in `std` after including `<cstring>`.
namespace std {
  /// Converts ch to unsigned char and locates the first occurrence of that value in the initial count bytes (each interpreted as unsigned char) of the object pointed to by ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/memchr)
  const void* memchr(const void* ptr, int ch, std::size_t count);
  /// Converts ch to unsigned char and locates the first occurrence of that value in the initial count bytes (each interpreted as unsigned char) of the object pointed to by ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/memchr)
  void* memchr(void* ptr, int ch, std::size_t count);
  /// Reinterprets the objects pointed to by lhs and rhs as arrays of unsigned char and compares the first count bytes of these arrays. The comparison is done lexicographically.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/memcmp)
  int memcmp(const void* lhs, const void* rhs, std::size_t count);
  /// Copies count bytes from the object pointed to by src to the object pointed to by dest. Both objects are reinterpreted as arrays of unsigned char.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/memcpy)
  void* memcpy(void* dest, const void* src, std::size_t count);
  /// Copies count characters from the object pointed to by src to the object pointed to by dest. Both objects are reinterpreted as arrays of unsigned char.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/memmove)
  void* memmove(void* dest, const void* src, std::size_t count);
  /// Copies the value static_cast<unsigned char>(ch) into each of the first count characters of the object pointed to by dest. 
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/memset)
  void* memset(void* dest, int ch, std::size_t count);
  /// Appends a copy of the character string pointed to by src to the end of the character string pointed to by dest. The character src replaces the null terminator at the end of dest. The resulting byte string is null-terminated.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strcat)
  char* strcat(char* dest, const char* src);
  /// Finds the first occurrence of the character static_cast<char>(ch) in the byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strchr)
  const char* strchr(const char* str, int ch);
  /// Finds the first occurrence of the character static_cast<char>(ch) in the byte string pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strchr)
  char* strchr(char* str, int ch);
  /// Compares two null-terminated byte strings lexicographically.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strcmp)
  int strcmp(const char* lhs, const char* rhs);
  /// Compares two null-terminated byte strings according to the current locale as defined by the LC_COLLATE category.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strcoll)
  int strcoll(const char* lhs, const char* rhs);
  /// Copies the character string pointed to by src, including the null terminator, to the character array whose first element is pointed to by dest.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strcpy)
  char* strcpy(char* dest, const char* src);
  /// Returns the length of the maximum initial segment of the byte string pointed to by dest, that consists of only the characters not found in byte string pointed to by src.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strcspn)
  std::size_t strcspn(const char *dest, const char *src);
  /// Returns a pointer to the textual description of the system error code errnum, identical to the description that would be printed by std::perror().
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strerror)
  char* strerror(int errnum);
  /// Returns the length of the given byte string, that is, the number of characters in a character array whose first element is pointed to by str up to and not including the first null character. The behavior is undefined if there is no null character in the character array pointed to by str.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strlen)
  std::size_t strlen(const char* str);
  /// Appends a byte string pointed to by src to a byte string pointed to by dest. At most count characters are copied. The resulting byte string is null-terminated.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strncat)
  char* strncat(char* dest, const char* src, std::size_t count);
  /// Compares at most count characters of two possibly null-terminated arrays. The comparison is done lexicographically. Characters following the null character are not compared.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strncmp)
  int strncmp(const char* lhs, const char* rhs, std::size_t count);
  /// Copies at most count characters of the byte string pointed to by src (including the terminating null character) to character array pointed to by dest.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strncpy)
  char* strncpy(char* dest, const char* src, std::size_t count);
  /// Scans the null-terminated byte string pointed to by dest for any character from the null-terminated byte string pointed to by breakset, and returns a pointer to that character.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strpbrk)
  const char* strpbrk(const char* dest, const char* breakset);
  /// Scans the null-terminated byte string pointed to by dest for any character from the null-terminated byte string pointed to by breakset, and returns a pointer to that character.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strpbrk)
  char* strpbrk(char* dest, const char* breakset);
  /// Finds the last occurrence of ch (after conversion to char) in the byte string pointed to by str. The terminating null character is considered to be a part of the string and can be found if searching for '\0'.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strrchr)
  const char* strrchr(const char* str, int ch);
  /// Finds the last occurrence of ch (after conversion to char) in the byte string pointed to by str. The terminating null character is considered to be a part of the string and can be found if searching for '\0'.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strrchr)
  char* strrchr(char* str, int ch);
  /// Returns the length of the maximum initial segment (span) of the byte string pointed to by dest, that consists of only the characters found in byte string pointed to by src.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strspn)
  size_t strspn(const char* dest, const char* src);
  /// Finds the first occurrence of the byte string needle in the byte string pointed to by haystack. The terminating null characters are not compared.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strstr)
  const char* strstr(const char* haystack, const char* needle);
  /// Finds the first occurrence of the byte string needle in the byte string pointed to by haystack. The terminating null characters are not compared.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strstr)
  char* strstr(char* haystack, const char* needle);
  /// Finds the next token in a null-terminated byte string pointed to by str. The separator characters are identified by null-terminated byte string pointed to by delim.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strtok)
  char* strtok(char* str, const char* delim);
  /// Transforms the null-terminated byte string pointed to by src into the implementation-defined form such that comparing two transformed strings with std::strcmp gives the same result as comparing the original strings with std::strcoll, in the current C locale.
  /// [cppreference](https://en.cppreference.com/w/cpp/string/byte/strxfrm)
  std::size_t strxfrm(char* dest, const char* src, std::size_t count);
}
