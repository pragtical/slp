/// Copy count bytes between non-overlapping regions. Returns dest.
void * memcpy(void *dest, const void *src, size_t count);

/// Copy bytes between regions that may overlap.
void * memmove(void *dest, const void *src, size_t count);

/// Copy a string including its terminating null byte into dest.
char * strcpy(char *dest, const char *src);
/// Copy up to `n` bytes and zero-pad a shorter source. A source at least `n` bytes long
/// leaves the destination unterminated.
char * strncpy(char *dest, const char *src, size_t count);
/// Append a string and its terminator. Reserve space for both strings and the final null
/// byte in advance.
char * strcat(char *dest, const char *src);
/// Append up to `n` characters and a terminator. The limit counts appended characters,
/// excluding the terminator.
char * strncat(char *dest, const char *src, size_t count);
/// Compare exactly `n` bytes as unsigned characters. Use the sign of the result for
/// ordering.
int memcmp(const void *a, const void *b, size_t count);

/// Compare two strings lexicographically. Equal strings return zero.
int strcmp(const char *a, const char *b);
/// Compare strings according to the current locale’s collation rules.
int strcoll(const char *a, const char *b);
/// Compare at most `n` characters, stopping at a null byte. A zero result means these
/// prefixes agree.
int strncmp(const char *a, const char *b, size_t count);
/// Produce a key that `strcmp` can use for locale-aware ordering. A result at least the
/// buffer size requires a larger buffer.
size_t strxfrm(char *dest, const char *src, size_t count);
/// Search the first `n` bytes for a value. The result points into the original buffer or is
/// `NULL`.
void * memchr(const void *buffer, int ch, size_t count);
/// Locate a character in a null-terminated string. Check for `NULL` before using the
/// returned pointer.
char * strchr(const char *s, int ch);
/// Count characters before the first rejected character. Use `s[strcspn(s, "\n")] = 0` to
/// trim a newline.
size_t strcspn(const char *s, const char *reject);
/// Find the first character from a set. A missing match returns `NULL`.
char * strpbrk(const char *s, const char *accept);
/// Locate a character in a null-terminated string. Check for `NULL` before using the
/// returned pointer.
char * strrchr(const char *s, int ch);
/// Measure the initial run containing only characters from the supplied set.
size_t strspn(const char *s, const char *accept);

/// Find the first occurrence of needle in haystack.
char * strstr(const char *haystack, const char *needle);
/// Split a writable string in place. Pass the buffer once and then `NULL` for subsequent
/// tokens. Calls share internal state.
char * strtok(char *s, const char *delimiters);

/// Fill count bytes with the unsigned byte value. Returns dest.
void * memset(void *dest, int value, size_t count);
/// Translate an error number into a message. Copy the result if it must survive later
/// calls.
char * strerror(int error_number);

/// Count bytes before the terminating null byte.
size_t strlen(const char *s);
