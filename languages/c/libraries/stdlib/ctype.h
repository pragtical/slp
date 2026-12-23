/// Test for a letter or digit. Pass `EOF` or a value representable as `unsigned char`.
int isalnum(int ch);
/// Test for a letter. Pass `EOF` or a value representable as `unsigned char`.
int isalpha(int ch);

/// Check whether the text is empty or contains only whitespace.
int isblank(int ch);
/// Test for a control character. Pass `EOF` or a value representable as `unsigned char`.
int iscntrl(int ch);

/// Check whether a character represents a digit.
int isdigit(int ch);
/// Test for a printable non-space character. Pass `EOF` or a value representable as
/// `unsigned char`.
int isgraph(int ch);
/// Test for a lowercase letter. Pass `EOF` or a value representable as `unsigned char`.
int islower(int ch);
/// Test for a printable character. Pass `EOF` or a value representable as `unsigned char`.
int isprint(int ch);
/// Test for a punctuation character. Pass `EOF` or a value representable as `unsigned
/// char`.
int ispunct(int ch);
/// Test for whitespace. Pass `EOF` or a value representable as `unsigned char`.
int isspace(int ch);
/// Test for an uppercase letter. Pass `EOF` or a value representable as `unsigned char`.
int isupper(int ch);
/// Test for a hexadecimal digit. Pass `EOF` or a value representable as `unsigned char`.
int isxdigit(int ch);

/// Convert letters to lowercase.
int tolower(int ch);

/// Convert letters to uppercase.
int toupper(int ch);
