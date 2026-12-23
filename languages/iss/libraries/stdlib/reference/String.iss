/// Returns the character with the specified ordinal value.
function Chr(X: Word): Char;

/// Returns the ordinal value of the specified character, integer or enumeration value.
function Ord(X: Ordinal): UInt64;

/// Returns a string containing Count characters starting at S [ Index ]. If Index is larger than the length of S , Copy returns an empty string. If Count specifies more characters than are available, only the characters from S [ Index ] to the end of S are returned.
function Copy(S: AnyString; Index, Count: Integer): AnyString;

/// Returns the length of the specified string or array.
function Length(var X): LongInt;

/// Returns a copy of the string S , but with all 7-bit ASCII characters between 'A' and 'Z' converted to lowercase. To convert other letters, such as 'É' , use AnsiLowerCase instead.
function LowerCase(const S: AnyString): AnyString;

/// Returns a copy of the string S , but with all 7-bit ASCII characters between 'a' and 'z' converted to uppercase. To convert other letters, such as 'é' , use AnsiUpperCase instead.
function UpperCase(const S: AnyString): AnyString;

/// Returns a string that is a copy of the given string converted to lowercase. The conversion uses the current Windows locale.
function AnsiLowerCase(S: String): String;

/// Returns a string that is a copy of the given string converted to uppercase. The conversion uses the current Windows locale.
function AnsiUpperCase(S: String): String;

/// Returns a string of length I with all characters set to character C .
function StringOfChar(C: Char; I : LongInt): String;

/// Removes a substring of Count characters from string S starting at S [ Index ]. If Index is larger than the length of S , no characters are deleted. If Count specifies more characters than remain starting at the S [ Index ], Delete removes the rest of the string.
procedure Delete(var S: AnyString; Index, Count: Integer);

/// Merges Source into Dest at the position Dest [ Index ]. If Index is larger than the length of Dest , Insert appends Source to Dest .
procedure Insert(Source: AnyString; var Dest: AnyString; Index: Integer);

/// This function is deprecated. It is equivalent to calling StringChangeEx with the SupportDBCS parameter set to False .
function StringChange(var S: String; const FromStr, ToStr: String): Integer;

/// Changes all occurrences in S of FromStr to ToStr . If SupportDBCS is True (recommended unless you require binary safety), double-byte character sequences in S are recognized and handled properly. Otherwise, the function behaves in a binary-safe manner. Returns the number of times FromStr was matched and changed.
function StringChangeEx(var S: String; const FromStr, ToStr: String; const SupportDBCS: Boolean): Integer;

/// Searches for SubStr within S and returns the first index of SubStr within S , 1-based. If SubStr is not found, Pos returns zero. The Pos function is case-sensitive.
function Pos(SubStr, S: AnyString): Integer;

/// Searches for SubStr within S and returns the last index of SubStr within S , 1-based. If SubStr is not found, RPos returns zero. The RPos function is case-sensitive.
function RPos(const SubStr, S: String): Integer;

/// Adds a quote (") character to the left and right sides of the string if the string contains a space and does not already have quotes. This is primarily used when spawning another process with a long filename as one of the parameters.
function AddQuotes(const S: String): String;

/// Opposite of AddQuotes ; removes any quotes around the string.
function RemoveQuotes(const S: String): String;

/// Expands all %-encoded characters in the string (see RFC 2396 ). Returns True if all were successfully expanded.
function ConvertPercentStr(var S: String): Boolean;

/// Returns the specified string with a . full stop character ( U+002E ) appended, unless the string is empty, already ends with a sentence-terminating character, ends with a control character (such as CR or LF), or ends with a Thai or Lao character (these do not end sentences with a full stop), in which case the string is returned unchanged.
function AddPeriod(const S: String): String;

/// Compares the strings S1 and S2 and returns 0 if they are equal. If S1 is greater than S2 , CompareText returns an integer greater than 0. If S1 is less than S2 , CompareText returns an integer less than 0. The CompareText function is not case-sensitive.
function CompareText(const S1, S2: String): Integer;

/// Compares S1 to S2 , with case-sensitivity. The return value is less than 0 if S1 is less than S2 , 0 if S1 equals S2 , or greater than 0 if S1 is greater than S2 .
function CompareStr(const S1, S2: String): Integer;

/// Compares the strings S1 and S2 and returns True if they are equal. The SameText function is not case-sensitive.
function SameText(const S1, S2: String): Boolean;

/// Compares S1 to S2 , with case-sensitivity. The return value is True if they are equal.
function SameStr(const S1, S2: String): Boolean;

/// Returns True if the last path component of the specified pattern contains a wildcard.
function IsWildcard(const Pattern: String): Boolean;

/// Returns True if the specified text matches the specified pattern.
function WildcardMatch(const Text, Pattern: String): Boolean;

/// Formats the string Format using the series of arguments in the open array Args . Formatting is controlled by the format string Format ; the results are returned as a string. An exception will be raised if an invalid format string is specified, too few arguments are passed, or if any arguments are of the wrong type.
function Format(const Format: String; const Args: array of const): String;

/// Trims leading and trailing spaces and control characters from the given string S .
function Trim(const S: AnyString): AnyString;

/// Trims leading spaces and control characters from the given string S .
function TrimLeft(const S: String): String;

/// Trims trailing spaces and control characters from the given string S .
function TrimRight(const S: String): String;

/// Joins two or more strings together separated by the given separator.
function StringJoin(const Separator: String; const Values: TArrayOfString): String;

/// Splits the given string into substrings, using the given characters or strings to be used as separator. Empty substrings can be ignored. TSplitType is defined as: TSplitType = (stAll, stExcludeEmpty, stExcludeLastEmpty);
function StringSplit(const S: String; const Separators: TArrayOfString; const Typ: TSplitType): TArrayOfString;

/// Splits the given string into substrings, using the given characters or strings to be used as separator. Empty substrings can be ignored. Use the Quote parameter to specify the start and end character of a quoted part of the string where separators are ignored. TSplitType is defined as: TSplitType = (stAll, stExcludeEmpty, stExcludeLastEmpty);
function StringSplitEx(const S: String; const Separators: TArrayOfString; const Quote: Char; const Typ: TSplitType): TArrayOfString;

/// The StrToIntDef function converts the string passed in S into a number. If S does not represent a valid number, StrToIntDef returns the number passed in Def .
function StrToIntDef(S: String; Def: LongInt): LongInt;

/// The StrToInt function converts the string passed in S into a number. Returns -1 if not successful.
function StrToInt(S: String): LongInt;

/// The StrToInt64Def function converts the string passed in S into a 64-bit number. If S does not represent a valid 64-bit number, StrToInt64Def returns the 64-bit number passed in Def .
function StrToInt64Def(S: String; Def: Int64): Int64;

/// The StrToInt64 function converts the string passed in S into a 64-bit number. Raises an exception if not successful.
function StrToInt64(S: String): Int64;

/// The StrToUInt64Def function converts the string passed in S into an unsigned 64-bit number. If S does not represent a valid unsigned 64-bit number, StrToUInt64Def returns the unsigned 64-bit number passed in Def .
function StrToUInt64Def(S: String; Def: UInt64): UInt64;

/// The StrToUInt64 function converts the string passed in S into an unsigned 64-bit number. Raises an exception if not successful.
function StrToUInt64(S: String): UInt64;

/// The StrToFloat function converts the string passed in S into a floating point number. The character used for the decimal point should always be a dot. Raises an exception if not successful.
function StrToFloat(S: String): Extended;

/// The StrToColor function converts the string passed in S into a color. Raises an exception if not successful. The same values are accepted as by the WizardBackColor [Setup] section directive: the forms # rrggbb , # rgb , and $ bbggrr , and color names such as orange and cornflowerblue .
function StrToColor(const S: String): TColor;

/// The IntToStr function converts a 64-bit number into a string.
function IntToStr(I: Int64): String;

/// The UIntToStr function converts an unsigned 64-bit number into a string.
function UIntToStr(I: UInt64): String;

/// The FloatToStr function converts a floating point number into a string. The character used for the decimal point will always be a dot.
function FloatToStr(E: Extended): String;

/// Returns the length in characters of the character in the specified string at the specified index, which is currently always 1.
function CharLength(const S: String; const Index: Integer): Integer;

/// Returns the specified string with a trailing backslash added, unless the string is empty or already ends in a slash or backslash.
function AddBackslash(const S: String): String;

/// Returns the specified string with any trailing slashes/backslashes removed, unless the string specifies the root directory of a drive (e.g. C:\ or \ ), in which case it leaves 1 slash.
function RemoveBackslashUnlessRoot(const S: String): String;

/// Returns the specified string with any trailing slashes/backslashes removed.
function RemoveBackslash(const S: String): String;

/// Combines a directory and file name into a single path. If Filename is empty the result is an empty string. If Filename already starts with a drive letter or slash it is returned unchanged. Otherwise a single backslash is inserted between Dir and Filename when needed.
function PathCombine(const Dir, Filename: String): String;

/// Returns True if the specified string contains characters that are never allowed in paths, or characters and path components that are accepted by the system but might present a security problem (such as '..' and sometimes ':' ). Set AllowDriveLetterColon to True when the first character may be a drive letter followed by a colon.
function PathHasInvalidCharacters(const S: String; const AllowDriveLetterColon: Boolean): Boolean;

/// Returns True if the specified path begins with a drive letter and colon, or a slash.
function PathIsRooted(const Filename: String): Boolean;

/// Returns the specified string minus any superfluous slashes, and with any forward slashes converted to backslashes. Does not remove a double backslash at the beginning of the string, since that signifies a UNC path.
function PathNormalizeSlashes(const S: String): String;

/// Returns True if the specified strings (typically filenames) are equal. Uses a locale-independent "ordinal" comparison, which is important when comparing filenames/paths. Ignores case.
function PathSame(const S1, S2: String): Boolean;

/// Returns True if S starts with (or is equal to) AStartsWith . Uses a locale-independent "ordinal" comparison, which is important when comparing filenames/paths. Optionally ignores case.
function PathStartsWith(const S, AStartsWith: String; const IgnoreCase: Boolean): Boolean;

/// Returns True if S ends with (or is equal to) AEndsWith . Uses a locale-independent "ordinal" comparison, which is important when comparing filenames/paths. Optionally ignores case.
function PathEndsWith(const S, AEndsWith: String; const IgnoreCase: Boolean): Boolean;

/// Takes the file name passed in FileName and changes the extension of the file name to the extension passed in Extension .
function ChangeFileExt(const FileName, Extension: String): String;

/// Extracts the extension part of the given file name. The resulting string includes the period character that separates the name and extension parts. The resulting string is empty if the given filename has no extension.
function ExtractFileExt(const FileName: String): String;

/// Extracts the drive and directory parts of the given file name, excluding a trailing backslash (unless it is a root directory). The resulting string is empty if FileName contains no drive and directory parts.
function ExtractFileDir(const FileName: String): String;

/// Extracts the drive and directory parts of the given file name, including a trailing backslash. The resulting string is the leftmost characters of FileName , up to and including the colon or backslash that separates the path information from the name and extension. The resulting string is empty if FileName contains no drive and directory parts.
function ExtractFilePath(const FileName: String): String;

/// Extracts the name and extension parts of the given file name. The resulting string is the rightmost characters of FileName , starting with the first character after the colon or backslash that separates the path information from the name and extension. The resulting string is equal to FileName if FileName contains no drive and directory parts.
function ExtractFileName(const FileName: String): String;

/// Returns a string containing the 'drive' portion of a fully qualified path name for the file passed in FileName . For file names with drive letters, the resulting string is in the form <drive>: . For file names with a UNC path the resulting string is in the form \\<servername>\<sharename> . If the given path contains neither style of path prefix, the result is an empty string.
function ExtractFileDrive(const FileName: String): String;

/// Converts a fully qualified path name into a relative path name. The DestName parameter specifies the file name (including path) to be converted. BaseName is the fully qualified name of the base directory to which the returned path name should be relative. BaseName may or may not include a file name, but it must include the final path delimiter. ExtractRelativePath strips out common path directories and inserts ..\ for each level up from the BaseName .
function ExtractRelativePath(const BaseName, DestName: String): String;

/// Returns a string containing a fully qualified path name for the file passed in FileName . A fully qualified path name includes the drive letter and any directory and subdirectories in addition to the file name and extension. An empty string is returned if the input is an empty string or contains only spaces. An exception will be raised upon failure, which is only known to happen when the input or output path exceeds 32K characters.
function ExpandFileName(const FileName: String): String;

/// Returns a string containing a fully qualified path name for the file passed in FileName . A fully qualified path name includes the drive portion of the filename in the UNC format \\<servername>\<sharename> if the drive letter is mapped to a network resource instead of a local drive and any directory and subdirectories in addition to the file name and extension.
function ExpandUNCFileName(const FileName: String): String;

/// Converts a normal path to a fully qualified extended-length path (also known as a super path). Does not fail if the specified path already is an extended-length path. An empty string is returned if the input is an empty string or contains only spaces. An exception will be raised upon failure, which is only known to happen when the input or output path exceeds 32K characters.
function PathConvertNormalToSuper(const Filename: String): String;

/// Converts an extended-length path (also known as a super path) to a normal path.
function PathConvertSuperToNormal(const FileName: String): String;

/// Returns the current date and time as a string using the specified formatting. The following format specifiers are supported: d Displays the day as a number without a leading zero (1-31). dd Displays the day as a number with a leading zero (01-31). ddd Displays the day as an abbreviation (Sun-Sat). dddd Displays the day as a full name (Sunday-Saturday). ddddd Displays the date using the system's short date format. dddddd Displays the date using the system's long date format. m Displays the month as a number without a leading zero (1-12). If the m specifier immediately follows an h or hh specifier, the minute rather than the month is displayed. mm Displays the month as a number with a leading zero (01-12). If the mm specifier immediately follows an h or hh specifier, the minute rather than the month is displayed. mmm Displays the month as an abbreviation (Jan-Dec). mmmm Displays the month as a full name (January-December). yy Displays the year as a two-digit number (00-99). yyyy Displays the year as a four-digit number (0000-9999). h Displays the hour without a leading zero (0-23). hh Displays the hour with a leading zero (00-23). n Displays the minute without a leading zero (0-59). nn Displays the minute with a leading zero (00-59). s Displays the second without a leading zero (0-59). ss Displays the second with a leading zero (00-59). t Displays the time using the system's short time format. tt Displays the time using the system's long time format. am/pm Uses the 12-hour clock for the preceding h or hh specifier. Displays am for any hour before noon, and pm for any hour after noon. The am/pm specifier can use lower, upper, or mixed case, and the result is displayed accordingly. a/p Uses the 12-hour clock for the preceding h or hh specifier. Displays a for any hour before noon, and p for any hour after noon. The a/p specifier can use lower, upper, or mixed case, and the result is displayed accordingly. / Displays the date separator character given by the DateSeparator parameter. If DateSeparator is set to #0 , the system's date separator character will be used instead. : Displays the time separator character given by the TimeSeparator parameter. If TimeSeparator is set to #0 , the system's time separator character will be used instead. 'xx'/"xx" Characters enclosed in single or double quotes are displayed as-is, and do not affect formatting. Format specifiers may be written in upper case as well as in lower case letters. Both produce the same result.
function GetDateTimeString(const DateTimeFormat: String; const DateSeparator, TimeSeparator: Char): String;

/// Sets the length of a string or dynamic array.
procedure SetLength(var X; L: LongInt);

/// Translates an ANSI string to a string with characters from the OEM-defined character set.
procedure CharToOemBuff(var S: AnsiString);

/// Translates a string with characters from the OEM-defined character set into an ANSI string.
procedure OemToCharBuff(var S: AnsiString);

/// Encodes a Unicode string into a UTF-8 encoded ANSI string.
function Utf8Encode(const S: String): AnsiString;

/// Decodes a UTF-8 encoded ANSI string into a Unicode string.
function Utf8Decode(const S: AnsiString): String;

/// Returns the MD5 sum of the specified string, as a string.
function GetMD5OfString(const S: AnsiString): String;

/// Returns the MD5 sum of the specified string, as a string.
function GetMD5OfUnicodeString(const S: String): String;

/// Returns the SHA-1 hash of the specified string, as a string.
function GetSHA1OfString(const S: AnsiString): String;

/// Returns the SHA-1 hash of the specified string, as a string.
function GetSHA1OfUnicodeString(const S: String): String;

/// Returns the SHA-256 hash of the specified string, as a string.
function GetSHA256OfString(const S: AnsiString): String;

/// Returns the SHA-256 hash of the specified string, as a string.
function GetSHA256OfUnicodeString(const S: String): String;

/// Returns a localized error message string that corresponds to the given operating system error code.
function SysErrorMessage(ErrorCode: Cardinal): String;

/// Returns a minimized filename that will not take more than MaxLen pixels to display with the given font. The minimizing is done by replacing the middle part with '...' as needed.
function MinimizePathName(const Filename: String; const Font: TFont; MaxLen: Integer): String;
