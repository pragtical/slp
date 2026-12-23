/// Select locale settings for the requested category. Use an empty locale string to adopt
/// the environment.
char * setlocale(int category, const char *locale);
/// Read locale-specific separators and currency formatting rules. Copy retained values
/// before changing the locale.
struct lconv * localeconv(void);
