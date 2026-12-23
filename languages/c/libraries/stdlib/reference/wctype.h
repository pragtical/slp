/// Checks if the given wide character is an alphanumeric character, i.e. either a number (0123456789), an uppercase letter (ABCDEFGHIJKLMNOPQRSTUVWXYZ), a lowercase letter (abcdefghijklmnopqrstuvwxyz) or any alphanumeric character specific to the current locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswalnum)
int iswalnum(wint_t ch);

/// Checks if the given wide character is an alphabetic character, i.e. either an uppercase letter (ABCDEFGHIJKLMNOPQRSTUVWXYZ), a lowercase letter (abcdefghijklmnopqrstuvwxyz) or any alphabetic character specific to the current locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswalpha)
int iswalpha(wint_t ch);

/// Checks if the given wide character is classified as blank character (that is, a whitespace character used to separate words in a sentence) by the current C locale. In the default C locale, only space (0x20) and horizontal tab (0x09) are blank characters.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswblank)
int iswblank(wint_t ch);

/// Checks if the given wide character is a control character, i.e. codes 0x00-0x1F and 0x7F and any control characters specific to the current locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswcntrl)
int iswcntrl(wint_t ch);

/// Classifies the wide character wc using the current C locale's LC_CTYPE category identified by desc.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswctype)
int iswctype(wint_t wc, wctype_t desc);

/// Checks if the given wide character corresponds (if narrowed) to one of the ten decimal digit characters 0123456789.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswdigit)
int iswdigit(wint_t ch);

/// Checks if the given wide character has a graphical representation, i.e. it is either a number (0123456789), an uppercase letter (ABCDEFGHIJKLMNOPQRSTUVWXYZ), a lowercase letter (abcdefghijklmnopqrstuvwxyz), a punctuation character (!"#$%&'()*+,-./:;<=>?@[\]^_`{|}~) or any graphical character specific to the current C locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswgraph)
int iswgraph(wint_t ch);

/// Checks if the given wide character is a lowercase letter, i.e. one of abcdefghijklmnopqrstuvwxyz or any lowercase letter specific to the current locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswlower)
int iswlower(wint_t ch);

/// Checks if the given wide character can be printed, i.e. it is either a number (0123456789), an uppercase letter (ABCDEFGHIJKLMNOPQRSTUVWXYZ), a lowercase letter (abcdefghijklmnopqrstuvwxyz), a punctuation character (!"#$%&'()*+,-./:;<=>?@[\]^_`{!}~), space or any printable character specific to the current C locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswprint)
int iswprint(wint_t ch);

/// Checks if the given wide character is a punctuation character, i.e. it is one of !"#$%&'()*+,-./:;<=>?@[\]^_`{|}~ or any punctuation character specific to the current locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswpunct)
int iswpunct(wint_t ch);

/// Checks if the given wide character is a whitespace character, i.e. either space (0x20), form feed (0x0c), line feed (0x0a), carriage return (0x0d), horizontal tab (0x09), vertical tab (0x0b) or any whitespace character specific to the current locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswspace)
int iswspace(wint_t ch);

/// Checks if the given wide character is an uppercase letter, i.e. one of ABCDEFGHIJKLMNOPQRSTUVWXYZ or any uppercase letter specific to the current locale.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswupper)
int iswupper(wint_t ch);

/// Checks if the given wide character corresponds (if narrowed) to a hexadecimal numeric character, i.e. one of 0123456789abcdefABCDEF.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/iswxdigit)
int iswxdigit(wint_t ch);

/// Maps the wide character wc using the current C locale's LC_CTYPE mapping category identified by desc.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/towctrans)
wint_t towctrans(wint_t wc, wctrans_t desc);

/// Converts the given wide character to lowercase, if possible.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/towlower)
wint_t towlower(wint_t wc);

/// Converts the given wide character to uppercase, if possible.
/// [cppreference](https://en.cppreference.com/w/c/string/wide/towupper)
wint_t towupper(wint_t wc);

/// Constructs a value of type wctrans_t that describes a LC_CTYPE category of wide character mapping. It may be one of the standard mappings, or a locale-specific mapping, such as "tojhira" or "tojkata".
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wctrans)
wctrans_t wctrans(const char* str);

/// Transformation descriptor from `wctrans`. Pass a nonzero descriptor to `towctrans` in the same locale.
typedef struct wctrans_t wctrans_t;

/// Constructs a value of type wctype_t that describes a LC_CTYPE category of wide character classification. It may be one of the standard classification categories, or a locale-specific category, such as "jkanji".
/// [cppreference](https://en.cppreference.com/w/c/string/wide/wctype)
wctype_t wctype(const char* str);

/// Character class descriptor from `wctype`. Check for zero before passing it to `iswctype`.
typedef struct wctype_t wctype_t;
