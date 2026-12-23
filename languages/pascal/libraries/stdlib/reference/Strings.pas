uses Strings;

/// Convert a null-terminated string to a shortstring.
function strpas(p:PAnsiChar): shortstring;

/// Length of a null-terminated string.
function strlen(p:PAnsiChar): sizeint;

/// Copy a pascal string to a null-terminated string.
function strpcopy(d : PAnsiChar;const s : shortstring): PAnsiChar;

/// Copy a null-terminated string.
function strcopy(dest,source : PAnsiChar): PAnsiChar;

/// Copy a null-terminated string, limited in length.
function strlcopy(dest,source : PAnsiChar;maxlen : SizeInt): PAnsiChar;

/// Copy a null-terminated string, return a pointer to the end.
function strecopy(dest,source : PAnsiChar): PAnsiChar;

/// Return a pointer to the end of a null-terminated string.
function strend(p : PAnsiChar): PAnsiChar;

/// Concatenate 2 null-terminated strings.
function strcat(dest,source : PAnsiChar): PAnsiChar;

/// Compare 2 null-terminated strings, case sensitive. Compares the null-terminated strings S1 and S2. The result is
function strcomp(str1,str2 : PAnsiChar): SizeInt;

/// Compare limited number of characters of 2 null-terminated strings. Compares maximum L characters of the null-terminated strings S1 and S2. The result is
function strlcomp(str1,str2 : PAnsiChar;l : SizeInt): SizeInt;

/// Compare 2 null-terminated strings, case insensitive. Compares the null-terminated strings S1 and S2, ignoring case. The result is
function stricomp(str1,str2 : PAnsiChar): SizeInt;

/// Compare limited number of characters in 2 null-terminated strings, ignoring case. Compares maximum L characters of the null-terminated strings S1 and S2, ignoring case. The result is
function strlicomp(str1,str2 : PAnsiChar;l : SizeInt): SizeInt;

/// Move a null-terminated string to new location.
function strmove(dest,source : PAnsiChar;l : SizeInt): PAnsiChar;

/// Concatenate 2 null-terminated strings, with length boundary.
function strlcat(dest,source : PAnsiChar;l : SizeInt): PAnsiChar;

/// Find first occurrence of a character in a null-terminated string.
function strscan(p : PAnsiChar;c : AnsiChar): PAnsiChar;

/// Scan a string for a character, case-insensitive.
function striscan(p : PAnsiChar;c : AnsiChar): PAnsiChar;

/// Find last occurrence of a character in a null-terminated string. Returns a pointer to the last occurrence of the character C in the null-terminated string P. If C does not occur, returns Nil.
function strrscan(p : PAnsiChar;c : AnsiChar): PAnsiChar;

/// Scan a string reversely for a character, case-insensitive.
function strriscan(p : PAnsiChar;c : AnsiChar): PAnsiChar;

/// Convert null-terminated string to all-lowercase.
function strlower(p : PAnsiChar): PAnsiChar;

/// Convert null-terminated string to all-uppercase. Converts P to an all-uppercase string. Returns P.
function strupper(p : PAnsiChar): PAnsiChar;

/// Search for a null-terminated substring in a null-terminated string.
function strpos(str1,str2 : PAnsiChar): PAnsiChar;

/// Return the position of a substring in a string, case insensitive.
function stripos(str1,str2 : PAnsiChar): PAnsiChar;

/// Allocate room for new null-terminated string.
function strnew(p : PAnsiChar): PAnsiChar;

/// Allocate memory for a new null-terminated string on the heap.
function stralloc(L : SizeInt): PAnsiChar;

/// disposes of a null-terminated string on the heap.
procedure strdispose(p : PAnsiChar);
