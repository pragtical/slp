#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSString`. Include `<Foundation/Foundation.h>`.
@interface NSString : NSObject

  /// Returns an array of all available string encodings, terminated by a null value.
  + (NSStringEncoding*)availableStringEncodings;

  /// Return the class used to store constant strings (those ascii strings placed in the source code using the @"this is a string" syntax). Use this method to obtain the constant string class rather than using the obsolete name NXConstantString in your code ... with more recent compiler versions the name of this class is variable (and will automatically be changed by GNUstep to avoid conflicts with the default implementation in the Objective-C runtime library).
  + (Class)constantStringClass;

  /// Returns the encoding used for any method accepting a C string. This value is determined automatically from the program's environment and cannot be changed programmatically. You should NOT override this method in an attempt to change the encoding being used... it won't work. In GNUstep, this encoding is determined by the initial value of the GNUSTEP_STRING_ENCODING environment variable. If this is not defined, NSISOLatin1StringEncoding is assumed.
  + (NSStringEncoding)defaultCStringEncoding;

  /// Returns the localized name of the encoding specified.
  + (NSString*)localizedNameOfStringEncoding: (NSStringEncoding)encoding;

  /// Returns an autoreleased string with given format using the default locale.
  + (NSString*)localizedStringWithFormat: (NSString*)format, ...;

  /// Concatenates the path components in the array and returns the result. This method does not remove empty path components, but does recognize an empty initial component as a special case meaning that the string returned will begin with a slash.
  + (NSString*)pathWithComponents: (NSArray*)components;

  /// Create an empty string.
  + (instancetype)string;

  /// Create a string based on the given C (char[]) string, which should be null-terminated and encoded in the default C string encoding. (Characters will be converted to unicode representation internally.)
  + (instancetype _Nullable)stringWithCString: (const char*)byteString;

  /// Create a string based on the given C (char[]) string, which should be null-terminated and encoded in the specified C string encoding. Characters may be converted to unicode representation internally.
  + (instancetype _Nullable)stringWithCString: (const char*)byteString encoding: (NSStringEncoding)encoding;

  /// Create a string based on the given C (char[]) string, which may contain null bytes and should be encoded in the default C string encoding. (Characters will be converted to unicode representation internally.)
  + (instancetype _Nullable)stringWithCString: (const char*)byteString length: (NSUInteger)length;

  /// Create a string of unicode characters.
  + (instancetype)stringWithCharacters: (const unichar*)chars length: (NSUInteger)length;

  /// Load contents of file at path into a new string. Will interpret file as containing direct unicode if it begins with the unicode byte order mark, else converts to unicode using default C string encoding.
  + (instancetype _Nullable)stringWithContentsOfFile: (NSString *)path;

  /// Load contents of file at path into a new string using the -initWithContentsOfFile:encoding:error: method.
  + (instancetype _Nullable)stringWithContentsOfFile: (NSString*)path encoding: (NSStringEncoding)enc error: (NSError**)error;

  /// Load contents of file at path into a new string using the -initWithContentsOfFile:usedEncoding:error: method.
  + (instancetype _Nullable)stringWithContentsOfFile: (NSString*)path usedEncoding: (NSStringEncoding *_Nullable)enc error: (NSError**)error;

  /// Load contents of given URL into a new string. Will interpret contents as containing direct unicode if it begins with the unicode byte order mark, else converts to unicode using default C string encoding.
  + (instancetype _Nullable)stringWithContentsOfURL: (NSURL*)url;

  /// Creates a new string using C printf-style formatting. First argument should be a constant format string, like ' @"float val = %f" ', remaining arguments should be the variables to print the values of, comma-separated.
  + (instancetype)stringWithFormat: (NSString*)format, ...;

  /// Create a copy of aString.
  + (instancetype)stringWithString: (NSString*)aString;

  /// Create a string based on the given UTF-8 string, null-terminated. Raises NSInvalidArgumentException if given NULL pointer.
  + (instancetype _Nullable)stringWithUTF8String: (const char*)bytes;

  /// Returns null-terminated UTF8 version of this unicode string. The char[] memory may come from an autoreleased object which will eventually go out of scope. The NSString concept of a 'character' is that of a UTF16 code point rather than a true Unicode character. As such some Unicode characters are represented by two UTF16 characters in an NSString (these two values are known as a 'surrogate pair'). When an NSString contains lone parts of a surrogate pair they cannot be converted to legal Unicode codepoints for encoding as UTF8, so the GNUstep implementation of this method uses the Unicode Replacement Character to indicate their presence (a lossy conversion). To check whether a string can be converted to UTF8 without any replacement characters, you can use the -canBeConvertedToEncoding: method, and then use the -dataUsingEncoding:allowLossyConversion: method or the -getCString:maxLength:encoding: method. NB. Returning a valid UTF8 containing replacement characters is different from the OSX implementation (tested 2026). In this situation OSX returns a NULL pointer, potentially causing a crash.
  - (const char *)UTF8String;

  /// Returns YES when scanning the receiver's text from left to right finds an initial digit in the range 1-9 or a letter in the set ('Y', 'y', 'T', 't'). Any trailing characters are ignored. Any leading whitespace or zeros or signs are also ignored. Returns NO if the above conditions are not met.
  - (BOOL)boolValue;

  /// Returns a pointer to a null terminated string of 8-bit characters in the default encoding. The memory pointed to is not owned by the caller, so the caller must copy its contents to keep it. Raises an NSCharacterConversionException if loss of information would occur during conversion. (See -canBeConvertedToEncoding: .)
  - (const char*)cString;

  /// Returns length of a version of this unicode string converted to bytes using the default C string encoding. If the conversion would result in information loss, the results are unpredictable. Check -canBeConvertedToEncoding: first.
  - (NSUInteger)cStringLength;

  /// Returns a pointer to a null terminated string of characters in the specified encoding. NB. under GNUstep you can used this to obtain a nul terminated utf-16 string (sixteen bit characters) as well as eight bit strings. The memory pointed to is not owned by the caller, so the caller must copy its contents to keep it. Raises an NSCharacterConversionException if loss of information would occur during conversion.
  - (const char*)cStringUsingEncoding: (NSStringEncoding)encoding;

  /// Returns whether this string can be converted to the given string encoding without information loss.
  - (BOOL)canBeConvertedToEncoding: (NSStringEncoding)encoding;

  /// Compares this string with aString ignoring case. Convenience for -compare:options:range: with the NSCaseInsensitiveSearch option, in the default locale.
  - (NSComparisonResult)caseInsensitiveCompare: (NSString*)aString;

  /// Returns unicode character at index. unichar is an unsigned short. Thus, a 16-bit character is returned.
  - (unichar)characterAtIndex: (NSUInteger)index;

  /// Returns the largest initial portion of this instance shared with aString. mask may be either NSCaseInsensitiveSearch or NSLiteralSearch . The latter requests a literal byte-by-byte comparison, which is fastest but may return inaccurate results in cases where two different composed character sequences may be used to express the same character.
  - (NSString*)commonPrefixWithString: (NSString*)aString options: (NSUInteger)mask;

  /// Compares this instance with aString. Returns NSOrderedAscending , NSOrderedDescending , or NSOrderedSame , depending on whether this instance occurs before or after string in lexical order, or is equal to it.
  - (NSComparisonResult)compare: (NSString*)aString;

  /// Compares this instance with aString. mask may be either NSCaseInsensitiveSearch or NSLiteralSearch . The latter requests a literal byte-by-byte comparison, which is fastest but may return inaccurate results in cases where two different composed character sequences may be used to express the same character.
  - (NSComparisonResult)compare: (NSString*)aString options: (NSUInteger)mask;

  /// Compares this instance with string. If locale is an NSLocale instance and ICU is available, performs a comparison using the ICU collator for that locale. If locale is an instance of a class other than NSLocale, perform a comparison using +[NSLocale currentLocale]. If locale is nil, or ICU is not available, use a POSIX-style collation (for example, latin capital letters A-Z are ordered before all of the lowercase letter, a-z.) mask may be NSLiteralSearch , which requests a literal byte-by-byte comparison, which is fastest but may return inaccurate results in cases where two different composed character sequences may be used to express the same character; NSCaseInsensitiveSearch , which ignores case differences; NSDiacriticInsensitiveSearch which ignores accent differences; NSNumericSearch , which sorts groups of digits as numbers, so "abc2" sorts before "abc100". compareRange refers to this instance, and should be set to 0..length to compare the whole string. Returns NSOrderedAscending , NSOrderedDescending , or NSOrderedSame , depending on whether this instance occurs before or after string in lexical order, or is equal to it.
  - (NSComparisonResult)compare: (NSString*)string options: (NSUInteger)mask range: (NSRange)compareRange locale: (id)locale;

  /// Attempts to complete this string as a path in the filesystem by finding a unique completion if one exists and returning it by reference in outputName (which must be a non-nil pointer), or if it finds a set of completions they are returned by reference in outputArray, if it is non-nil. filterTypes can be an array of strings specifying extensions to consider; files without these extensions will be ignored and will not constitute completions. Returns 0 if no match found, else a positive number that is only accurate if outputArray was non-nil.
  - (NSUInteger)completePathIntoString: (NSString * _Nullable * _Nonnull)outputName caseSensitive: (BOOL)flag matchesIntoArray: (NSArray * _Nullable * _Nullable)outputArray filterTypes: (NSArray*)filterTypes;

  /// Returns YES if the receiver contains string, otherwise, NO.
  - (BOOL)containsString: (NSString *)string;

  /// Converts string to a byte array in the given encoding, returning nil if this would result in information loss.
  - (NSData *_Nullable)dataUsingEncoding: (NSStringEncoding)encoding;

  /// Conversion to an encoding where byte order matters but is not specified (NSUnicodeStringEncoding, NSUTF16StringEncoding, NSUTF32StringEncoding) produces data with a Byte Order Marker (BOM) at the start of the data.
  - (NSData *_Nullable)dataUsingEncoding: (NSStringEncoding)encoding allowLossyConversion: (BOOL)flag;

  /// Returns a copy of the receiver normalised using the D form.
  - (NSString *)decomposedStringWithCanonicalMapping;

  /// Returns a copy of the receiver normalised using the KD form.
  - (NSString *)decomposedStringWithCompatibilityMapping;

  /// Returns self .
  - (NSString*)description;

  /// Returns the string's content as a double. Skips leading whitespace. Conversion is not localised (i.e. uses '.' as the decimal separator). Returns 0.0 on underflow or if the string does not contain a number.
  - (double)doubleValue;

  /// Enumerates linguistic tags in a given range, passing each to the provided block. @param range Range to enumerate. @param scheme Tagging scheme. @param options Options for tagging. @param orthography Orthography reference. @param block Block to call with each result.
  - (void)enumerateLinguisticTagsInRange: (NSRange)range scheme: (NSLinguisticTagScheme)scheme options: (NSLinguisticTaggerOptions)options orthography: (NSOrthography *)orthography usingBlock: (GSLinguisticTagRangeRangeBoolBlock)block;

  /// Returns the encoding with which this string can be converted without information loss that would result in most efficient character access.
  - (NSStringEncoding)fastestEncoding;

  /// Converts the receiver to a C string path expressed in the character encoding appropriate for the local host file system. This string will be automatically freed soon after it is returned, so copy it if you need it for long. NB. On mingw32 systems the filesystem representation of a path is a 16-bit unicode character string, so you should only pass the value returned by this method to functions expecting wide characters. This method uses [NSFileManager-fileSystemRepresentationWithPath:] to perform the conversion.
  - (const GSNativeChar*)fileSystemRepresentation;

  /// Returns the string's content as a float. Skips leading whitespace. Conversion is not localised (i.e. uses '.' as the decimal separator). Returns 0.0 on underflow or if the string does not contain a number.
  - (float)floatValue;

  /// Deprecated ... do not use. . Use -getCString:maxLength:encoding: instead.
  - (void)getCString: (char*)buffer;

  /// Deprecated ... do not use. . Use -getCString:maxLength:encoding: instead.
  - (void)getCString: (char*)buffer maxLength: (NSUInteger)maxLength;

  /// Retrieve up to maxLength bytes from the receiver into the buffer. In GNUstep, this method implements the actual behavior of the MacOS-X method rather than it's documented behavior ... The maxLength argument must be the size (in bytes) of the area of memory pointed to by the buffer argument. Returns YES on success. Returns NO if maxLength is too small to hold the entire string including a terminating nul character. If it returns NO, the terminating nul will not have been written to the buffer. Raises an exception if the string can not be converted to the specified encoding without loss of information. eg. If the receiver is @"hello" then the provided buffer must be at least six bytes long and the value of maxLength must be at least six if NSASCIIStringEncoding is requested, but they must be at least twelve if NSUnicodeStringEncoding is requested.
  - (BOOL)getCString: (char*)buffer maxLength: (NSUInteger)maxLength encoding: (NSStringEncoding)encoding;

  /// Deprecated ... do not use. . Use -getCString:maxLength:encoding: instead.
  - (void)getCString: (char*)buffer maxLength: (NSUInteger)maxLength range: (NSRange)aRange remainingRange: (NSRange*)leftoverRange;

  /// Converts the receiver to a C string path using the character encoding appropriate to the local file system. This string will be stored into buffer if it is shorter (number of characters) than size, otherwise NO is returned. NB. On mingw32 systems the filesystem representation of a path is a 16-bit unicode character string, so the buffer you pass to this method must be twice as many bytes as the size (number of characters) you expect to receive. This method uses [NSFileManager-fileSystemRepresentationWithPath:] to perform the conversion.
  - (BOOL)getFileSystemRepresentation: (GSNativeChar*)buffer maxLength: (NSUInteger)size;

  /// Determines the smallest range of lines containing aRange and returns the locations in that range. Lines are delimited by any of these character sequences, the longest (CRLF) sequence preferred. U+000A (linefeed) U+000D (carriage return) U+2028 (Unicode line separator) U+2029 (Unicode paragraph separator) U+000D U+000A (CRLF) The index of the first character of the line at or before aRange is returned in startIndex. The index of the first character of the next line after the line terminator is returned in endIndex. The index of the last character before the line terminator is returned contentsEndIndex. Raises an NSRangeException if the range is invalid, but permits the index arguments to be null pointers (in which case no value is returned in that argument).
  - (void)getLineStart: (NSUInteger *)startIndex end: (NSUInteger *)lineEndIndex contentsEnd: (NSUInteger *)contentsEndIndex forRange: (NSRange)aRange;

  /// Not implemented
  - (void)getParagraphStart: (NSUInteger *)startIndex end: (NSUInteger *)parEndIndex contentsEnd: (NSUInteger *)contentsEndIndex forRange: (NSRange)range;

  /// Returns whether this string starts with aString.
  - (BOOL)hasPrefix: (NSString*)aString;

  /// Returns whether this string ends with aString.
  - (BOOL)hasSuffix: (NSString*)aString;

  /// Return 28-bit hash value (in 32-bit integer). The top few bits are used for other purposes in a bitfield in the concrete string subclasses, so we must not use the full unsigned integer.
  - (NSUInteger)hash;

  /// In MacOS-X class clusters do not have designated initialisers, and there is a general rule that -init is treated as the designated initialiser of the class cluster, but that other intitialisers may not work as expected and would need to be individually overridden in any subclass. GNUstep tries to make it easier to subclass a class cluster, by making class clusters follow the same convention as normal classes, so the designated initialiser is the richest initialiser. This means that all other initialisers call the documented designated initialiser (which calls -init only for MacOS-X compatibility), and anyone writing a subclass only needs to override that one initialiser in order to have all the other ones work. For MacOS-X compatibility, you may also need to override various other initialisers. Exactly which ones, you will need to determine by trial on a MacOS-X system ... and may vary between releases of MacOS-X. So to be safe, on MacOS-X you probably need to re-implement all the class cluster initialisers you might use in conjunction with your subclass. NB. The GNUstep designated initialiser for the NSString class cluster has changed to -initWithBytesNoCopy:length:encoding:freeWhenDone: from -initWithCharactersNoCopy:length:freeWhenDone: and older code subclassing NSString will need to be updated.
  - (instancetype)init;

  /// Initialises the receiver with a copy of the supplied length of bytes, using the specified encoding. For NSUnicodeStringEncoding and NSUTF8String encoding, a Byte Order Marker (if present at the start of the data) is removed automatically. If the data can not be interpreted using the encoding, the receiver is released and nil is returned.
  - (instancetype _Nullable)initWithBytes: (const void*)bytes length: (NSUInteger)length encoding: (NSStringEncoding)encoding;

  /// Initialises the receiver with the supplied length of bytes, using the specified encoding. For NSUnicodeStringEncoding and NSUTF8String encoding, a Byte Order Marker (if present at the start of the data) is removed automatically. If the data is not in a format which can be used internally unmodified, it is copied, otherwise it is used as is. If the data is not copied the flag determines whether the string will free it when it is no longer needed (ie whether the new NSString instance 'owns' the memory). In the case of non-owned memory, it is the caller's responsibility to ensure that the data continues to exist and is not modified until the receiver is deallocated. If the data can not be interpreted using the encoding, the receiver is released and nil is returned. Note, this is the most basic initialiser for strings. In the GNUstep implementation, your subclasses may override this initialiser in order to have all other functionality.
  - (instancetype _Nullable)initWithBytesNoCopy: (void*)bytes length: (NSUInteger)length encoding: (NSStringEncoding)encoding freeWhenDone: (BOOL)flag;

  /// Initialize with given C string byteString, which should be null-terminated. Characters are converted to unicode based on the default C encoding. Copies the string.
  - (instancetype _Nullable)initWithCString: (const char*)byteString;

  /// Initialize with given C string byteString up to first nul byte. Characters converted to unicode based on the specified C encoding. Copies the string.
  - (instancetype _Nullable)initWithCString: (const char*)byteString encoding: (NSStringEncoding)encoding;

  /// Initialize with given C string byteString up to length, regardless of presence of null bytes. Characters converted to unicode based on the default C encoding. Copies the string.
  - (instancetype _Nullable)initWithCString: (const char*)byteString length: (NSUInteger)length;

  /// Initialize with given C string byteString up to length, regardless of presence of null bytes. Characters converted to unicode based on the default C encoding. Does not copy the string. If flag, frees its storage when this instance is deallocated. See -initWithBytesNoCopy:length:encoding:freeWhenDone: for more details.
  - (instancetype)initWithCStringNoCopy: (char*)byteString length: (NSUInteger)length freeWhenDone: (BOOL)flag;

  /// Initialize with given unicode chars up to length, regardless of presence of null bytes. Copies the string and frees copy when deallocated.
  - (instancetype)initWithCharacters: (const unichar*)chars length: (NSUInteger)length;

  /// Initialize with given unicode chars up to length, regardless of presence of null bytes. Does not copy the string. If flag, frees its storage when this instance is deallocated. See -initWithBytesNoCopy:length:encoding:freeWhenDone: for more details.
  - (instancetype)initWithCharactersNoCopy: (unichar*)chars length: (NSUInteger)length freeWhenDone: (BOOL)flag;

  /// Initialises the receiver with the contents of the file at path. Invokes [NSData-initWithContentsOfFile:] to read the file, then examines the data to infer its encoding type, and converts the data to a string using -initWithData:encoding: The encoding to use is determined as follows ... if the data begins with the 16-bit unicode Byte Order Marker, then it is assumed to be unicode data in the appropriate ordering and converted as such. If it begins with a UTF8 representation of the BOM, the UTF8 encoding is used. Otherwise, the default C String encoding is used. Releases the receiver and returns nil if the file could not be read and converted to a string.
  - (instancetype _Nullable)initWithContentsOfFile: (NSString*)path;

  /// Initialises the receiver with the contents of the file at path. Invokes [NSData-initWithContentsOfFile:] to read the file, then examines the data to infer its encoding type, and converts the data to a string using -initWithData:encoding: The encoding to use is determined as follows ... if the data begins with the 16-bit unicode Byte Order Marker, then it is assumed to be unicode data in the appropriate ordering and converted as such. If it begins with a UTF8 representation of the BOM, the UTF8 encoding is used. Otherwise, the default C String encoding is used. Releases the receiver and returns nil if the file could not be read and converted to a string.
  - (instancetype _Nullable)initWithContentsOfFile: (NSString*)path usedEncoding: (NSStringEncoding *_Nullable)enc error: (NSError**)error;

  /// Initialises the receiver with the contents of the given URL. Invokes [NSData+dataWithContentsOfURL:] to read the contents, then examines the data to infer its encoding type, and converts the data to a string using -initWithData:encoding: The encoding to use is determined as follows ... if the data begins with the 16-bit unicode Byte Order Marker, then it is assumed to be unicode data in the appropriate ordering and converted as such. If it begins with a UTF8 representation of the BOM, the UTF8 encoding is used. Otherwise, the default C String encoding is used. Releases the receiver and returns nil if the URL contents could not be read and converted to a string.
  - (instancetype _Nullable)initWithContentsOfURL: (NSURL*)url;

  /// Initialises the receiver with the supplied data, using the specified encoding. For NSUnicodeStringEncoding and NSUTF8String encoding, a Byte Order Marker (if present at the start of the data) is removed automatically. If the data can not be interpreted using the encoding, the receiver is released and nil is returned.
  - (instancetype _Nullable)initWithData: (NSData*)data encoding: (NSStringEncoding)encoding;

  /// Invokes -initWithFormat:locale:arguments: with a nil locale.
  - (instancetype)initWithFormat: (NSString*)format, ...;

  /// Invokes -initWithFormat:locale:arguments: with a nil locale.
  - (instancetype)initWithFormat: (NSString*)format arguments: (va_list)argList;

  /// Invokes -initWithFormat:locale:arguments:
  - (instancetype)initWithFormat: (NSString*)format locale: (NSDictionary*)locale, ...;

  /// Initialises the string using the specified format and locale to format the following arguments.
  - (instancetype)initWithFormat: (NSString*)format locale: (NSDictionary*)locale arguments: (va_list)argList;

  /// Initialize to be a copy of the given string.
  - (instancetype)initWithString: (NSString*)string;

  /// Initialize based on given null-terminated UTF-8 string bytes.
  - (instancetype _Nullable)initWithUTF8String: (const char *)bytes;

  /// Returns the string's content as an int. Current implementation uses a C runtime library function, which does not detect conversion errors -- use with care!
  - (int)intValue;

  /// Returns YES if the receiver represents an absolute path ... Returns NO otherwise. An absolute path in unix mode is one which begins with a slash or tilde. In windows mode a drive specification (eg C:) followed by a slash or backslash, is an absolute path, as is any path beginning with a tilde. In any mode a UNC path (//host/share...) is always absolute. In the default gnustep path handling mode, the rules are the same as for windows, except that a path whose root is a slash denotes an absolute path when running on unix and a relative path when running under windows.
  - (BOOL)isAbsolutePath;

  /// Returns whether the receiver and an anObject are equals as strings. If anObject isn't an NSString, returns NO.
  - (BOOL)isEqual: (id _Nullable)anObject;

  /// Returns whether this instance is equal as a string to aString. See also -compare: and related methods.
  - (BOOL)isEqualToString: (NSString*)aString;

  /// Returns a string containing the last path component of the receiver. The path component is the last non-empty substring delimited by the ends of the string, or by path separator characters. If the receiver only contains a root part, this method returns it. If there are no non-empty substrings, this returns an empty string. NB. In a windows UNC path, the host and share specification is treated as a single path component, even though it contains separators. So a string of the form '//host/share' may be returned. Other special cases are apply when the string is the root. @"foo/bar" produces @"bar" @"foo/bar/" produces @"bar" @"/foo/bar" produces @"bar" @"/foo" produces @"foo" @"/" produces @"/" (root is a special case) @"" produces @"" @"C:/" produces @"C:/" (root is a special case) @"C:" produces @"C:" @"//host/share/" produces @"//host/share/" (root is a special case) @"//host/share" produces @"//host/share"
  - (NSString*)lastPathComponent;

  /// Returns the number of Unicode characters in this string, including the individual characters of composed character sequences,
  - (NSUInteger)length;

  /// Returns the number of bytes needed to encode the receiver in the specified encoding (without adding a nul character terminator). Returns 0 if the conversion is not possible.
  - (NSUInteger)lengthOfBytesUsingEncoding: (NSStringEncoding)encoding;

  /// Determines the smallest range of lines containing aRange and returns the information as a range. Calls -getLineStart:end:contentsEnd:forRange: to do the work.
  - (NSRange)lineRangeForRange: (NSRange)aRange;

  /// Returns linguistic tags in the specified range using the given scheme and orthography. @param range Range of the string to analyze. @param scheme Tagging scheme to use. @param options Tagging options. @param orthography Orthography to guide analysis. @param tokenRanges Optional output for token ranges.
  - (NSArray *)linguisticTagsInRange: (NSRange)range scheme: (NSLinguisticTagScheme)scheme options: (NSLinguisticTaggerOptions)options orthography: (NSOrthography *)orthography tokenRanges: (NSArray **)tokenRanges;

  /// Compares this instance with string, using +[NSLocale currentLocale], ignoring case.
  - (NSComparisonResult)localizedCaseInsensitiveCompare: (NSString *)string;

  /// Compares this instance with string, using +[NSLocale currentLocale].
  - (NSComparisonResult)localizedCompare: (NSString *)string;

  /// Compares this instance with string as if sorted by Apple's Finder, using +[NSLocale currentLocale].
  - (NSComparisonResult)localizedStandardCompare: (NSString *)string;

  /// Returns a C string converted using the default C string encoding, which may result in information loss. The memory pointed to is not owned by the caller, so the caller must copy its contents to keep it.
  - (const char*)lossyCString;

  /// Returns a copy of the receiver with all characters converted to lowercase.
  - (NSString*)lowercaseString;

  /// Returns a size guaranteed to be large enough to encode the receiver in the specified encoding (without adding a nul character terminator). This may be larger than the actual number of bytes needed.
  - (NSUInteger)maximumLengthOfBytesUsingEncoding: (NSStringEncoding)encoding;

  /// Not implemented
  - (NSRange)paragraphRangeForRange: (NSRange)range;

  /// Returns the path components of the receiver separated into an array. If the receiver begins with a root sequence such as the path separator character (or a drive specification in windows) then that is used as the first element in the array. Empty components are removed. If a trailing path separator (which was not part of the root) was present, it is added as the last element in the array.
  - (NSArray*)pathComponents;

  /// Returns a new string containing the path extension of the receiver. The path extension is a suffix on the last path component which starts with the extension separator (a '.') (for example .tiff is the pathExtension for /foo/bar.tiff). Returns an empty string if no such extension exists. @"a.b" produces @"b" @"a.b/" produces @"b" @"/path/a.ext" produces @"ext" @"/path/a." produces @"" @"/path/.a" produces @"" (.a is not an extension to a file) @".a" produces @"" (.a is not an extension to a file)
  - (NSString*)pathExtension;

  /// Returns a copy of the receiver normalised using the C form.
  - (NSString *)precomposedStringWithCanonicalMapping;

  /// Returns a copy of the receiver normalised using the KC form.
  - (NSString *)precomposedStringWithCompatibilityMapping;

  /// Attempts to interpret the receiver as a property list and returns the result. If the receiver does not contain a string representation of a property list then the method returns nil. Containers (arrays and dictionaries) are decoded as mutable objects. There are three readable property list storage formats - The binary format used by [NSSerializer] does not concern us here, but there are two 'human readable' formats, the traditional OpenStep format (which is extended in GNUstep) and the XML format. The [NSArray-descriptionWithLocale:indent:] and [NSDictionary-descriptionWithLocale:indent:] methods both generate strings containing traditional style property lists , but [NSArray-writeToFile:atomically:] and [NSDictionary-writeToFile:atomically:] generate either traditional or XML style property lists depending on the value of the GSMacOSXCompatible and NSWriteOldStylePropertyLists user defaults. If GSMacOSXCompatible is YES then XML property lists are written unless NSWriteOldStylePropertyLists is also YES. By default GNUstep writes old style data and always supports reading of either style. The traditional format is more compact and more easily readable by people, but (without the GNUstep extensions) cannot represent date and number objects (except as strings). The XML format is more verbose and less readable, but can be fed into modern XML tools and thus used to pass data to non-OpenStep applications more readily. The traditional format is strictly ascii encoded, with any unicode characters represented by escape sequences. The XML format is encoded as UTF8 data. Both the traditional format and the XML format permit comments to be placed in property list documents. In traditional format the comment notations used in Objective-C programming are supported, while in XML format, the standard SGML comment sequences are used. See the documentation for [NSPropertyListSerialization] for more information on what a property list is. If the string cannot be parsed as a normal property list format, this method also tries to parse it as 'strings file' format (see the -propertyListFromStringsFileFormat method).
  - (id _Nullable)propertyList;

  /// Reads a property list (see -propertyList) from a simplified file format. This format is a traditional style property list file containing a single dictionary, but with the leading '{' and trailing '}' characters omitted. That is to say, the file contains only semicolon separated key/value pairs (and optionally comments). As a convenience, it is possible to omit the equals sign and the value, so an entry consists of a key string followed by a semicolon. In this case, the value for that key is assumed to be an empty string. // Strings file entries follow - key1 = " a string value"; key2; // This key has an empty string as a value. "Another key" = "a longer string value for th third key";
  - (NSDictionary *_Nullable)propertyListFromStringsFileFormat;

  /// Returns position of first character in this string that is in aSet. Positions start at 0. If the character is a composed character sequence, the range returned will contain the whole sequence, else just the character itself.
  - (NSRange)rangeOfCharacterFromSet: (NSCharacterSet*)aSet;

  /// Returns position of first character in this string that is in aSet. Positions start at 0. If the character is a composed character sequence, the range returned will contain the whole sequence, else just the character itself. mask may contain NSCaseInsensitiveSearch , NSLiteralSearch (don't consider alternate forms of composed characters equal), or NSBackwardsSearch (search from end of string).
  - (NSRange)rangeOfCharacterFromSet: (NSCharacterSet*)aSet options: (NSUInteger)mask;

  /// Returns position of first character in this string that is in aSet. Positions start at 0. If the character is a composed character sequence, the range returned will contain the whole sequence, else just the character itself. mask may contain NSCaseInsensitiveSearch , NSLiteralSearch (don't consider alternate forms of composed characters equal), or NSBackwardsSearch (search from end of string). Search only carried out within aRange.
  - (NSRange)rangeOfCharacterFromSet: (NSCharacterSet*)aSet options: (NSUInteger)mask range: (NSRange)aRange;

  /// Unicode utility method. If character at anIndex is part of a composed character sequence anIndex (note indices start from 0), returns the full range of this sequence.
  - (NSRange)rangeOfComposedCharacterSequenceAtIndex: (NSUInteger)anIndex;

  /// Not implemented
  - (NSRange)rangeOfComposedCharacterSequencesForRange: (NSRange)range;

  /// Invokes -rangeOfString:options: with no options.
  - (NSRange)rangeOfString: (NSString*)string;

  /// Invokes -rangeOfString:options:range: with the range set set to the range of the whole of the receiver.
  - (NSRange)rangeOfString: (NSString*)string options: (NSUInteger)mask;

  /// Returns the range giving the location and length of the first occurrence of aString within aRange. If aString does not exist in the receiver (an empty string is never considered to exist in the receiver), the length of the returned range is zero. If aString is nil, an exception is raised. If any part of aRange lies outside the range of the receiver, an exception is raised. The options mask may contain the following options - NSCaseInsensitiveSearch NSLiteralSearch NSBackwardsSearch NSAnchoredSearch The NSAnchoredSearch option means aString must occur at the beginning (or end, if NSBackwardsSearch is also given) of the string. Options should be OR'd together using '|' .
  - (NSRange)rangeOfString: (NSString*)aString options: (NSUInteger)mask range: (NSRange)aRange;

  /// Not implemented
  - (NSRange)rangeOfString: (NSString *)aString options: (NSStringCompareOptions)mask range: (NSRange)searchRange locale: (NSLocale *)locale;

  /// Returns the smallest encoding with which this string can be converted without information loss.
  - (NSStringEncoding)smallestEncoding;

  /// Returns a string where a prefix of the current user's home directory is abbreviated by '~', or returns the receiver (or an immutable copy) if it was not found to have the home directory as a prefix.
  - (NSString*)stringByAbbreviatingWithTildeInPath;

  /// Constructs a new ASCII string which is a representation of the receiver in which characters are escaped where necessary in order to produce a version of the string legal for inclusion within a URL. The original string is converted to bytes using the specified encoding and then those bytes are escaped unless they correspond to 'legal' ASCII characters. The byte values escaped are any below 32 and any above 126 as well as 32 (space), 34 ("), 35 (#), 37 (%), 60 (<), 62 (>), 91 ([), 92 (\), 93 (]), 94 (^), 96 (~), 123 ({), 124 (|), and 125 (}). Returns nil if the receiver cannot be represented using the specified encoding. NB. This behavior is MacOS-X (4.2) compatible, and it should be noted that it does not produce a string suitable for use as a field value in a url-encoded form as it does not escape the '+', '=' and '&' characters used in such forms. If you need to add a string as a form field value (or name) you must add percent escapes for those characters yourself.
  - (NSString *_Nullable)stringByAddingPercentEscapesUsingEncoding: (NSStringEncoding)e;

  /// Constructs a new string consisting of this instance followed by the string specified by format.
  - (NSString*)stringByAppendingFormat: (NSString*)format, ...;

  /// Returns a new string with the path component given in aString appended to the receiver. This removes trailing path separators from the receiver and the root part from aString and replaces them with a single slash as a path separator. Also condenses any multiple separator sequences in the result into single path separators. @"" with @"file" produces @"file" @"path" with @"file" produces @"path/file" @"/" with @"file" produces @"/file" @"/" with @"file" produces @"/file" @"/" with @"/file" produces @"/file" @"path with @"C:/file" produces @"path/file" NB. Do not use this method to modify strings other than filesystem paths as the behavior in such cases is undefined ... for instance the string may have repeated slashes or slash-dot-slash sequences removed.
  - (NSString*)stringByAppendingPathComponent: (NSString*)aString;

  /// Returns a new string with the path extension given in aString appended to the receiver after an extensionSeparator ('.'). If the receiver has trailing path separator characters, they are stripped before the extension separator is added. If the receiver contains no components after the root, the extension cannot be appended (an extension can only be appended to a file name), so a copy of the unmodified receiver is returned. An empty string may be used as an extension ... in which case the extension separator is appended. This behavior mirrors that of the -stringByDeletingPathExtension method. @"Mail" with @"app" produces @"Mail.app" @"Mail.app" with @"old" produces @"Mail.app.old" @"file" with @"" produces @"file." @"/" with @"app" produces @"/" (no file name to append to) @"" with @"app" produces @"" (no file name to append to) NB. Do not use this method to modify strings other than filesystem paths as the behavior in such cases is undefined ... for instance the string may have repeated slashes or slash-dot-slash sequences removed.
  - (NSString*)stringByAppendingPathExtension: (NSString*)aString;

  /// Constructs a new string consisting of this instance followed by the aString.
  - (NSString*)stringByAppendingString: (NSString*)aString;

  /// Returns a new string with the last path component (including any final path separators) removed from the receiver. A string without a path component other than the root is returned without alteration. See -lastPathComponent for a definition of a path component. @"hello/there" produces @"hello" (a relative path) @"hello" produces @"" (a relative path) @"/hello" produces @"/" (an absolute unix path) @"/" produces @"/" (an absolute unix path) @"C:file" produces @"C:" (a relative windows path) @"C:" produces @"C:" (a relative windows path) @"C:/file" produces @"C:/" (an absolute windows path) @"C:/" produces @"C:/" (an absolute windows path) @"//host/share/file" produces @"//host/share/" (a UNC path) @"//host/share/" produces @"//host/share/" (a UNC path) @"//path/file" produces @"//path" (an absolute Unix path) NB. Do not use this method to modify strings other than filesystem paths as the behavior in such cases is undefined ... for instance the string may have repeated slashes or slash-dot-slash sequences removed.
  - (NSString*)stringByDeletingLastPathComponent;

  /// Returns a new string with the path extension removed from the receiver. Strips any trailing path separators before checking for the extension separator. NB. This method does not consider a string which contains nothing between the root part and the extension separator ('.') to be a path extension. This mirrors the behavior of the -stringByAppendingPathExtension: method. @"file.ext" produces @"file" @"/file.ext" produces @"/file" @"/file.ext/" produces @"/file" (trailing path separators are ignored) @"/file..ext" produces @"/file." @"/file." produces @"/file" @"/.ext" produces @"/.ext" (there is no file to strip from) @".ext" produces @".ext" (there is no file to strip from) NB. Do not use this method to modify strings other than filesystem paths as the behavior in such cases is undefined ... for instance the string may have repeated slashes or slash-dot-slash sequences removed.
  - (NSString*)stringByDeletingPathExtension;

  /// Returns a string created by expanding the initial tilde ('~') and any following username to be the home directory of the current user or the named user. Returns the receiver or an immutable copy if it was not possible to expand it.
  - (NSString*)stringByExpandingTildeInPath;

  /// Returns a copy of the receiver suitable for comparison with the supplied options and locale.
  - (NSString *)stringByFoldingWithOptions: (NSStringCompareOptions)options locale: (NSLocale *)locale;

  /// Returns a string formed by extending or truncating the receiver to newLength characters. If the new string is larger, it is padded by appending characters from padString (appending it as many times as required). The first character from padString to be appended is specified by padIndex.
  - (NSString*)stringByPaddingToLength: (NSUInteger)newLength withString: (NSString*)padString startingAtIndex: (NSUInteger)padIndex;

  /// Returns a new string where the substring in the given range is replaced by the passed string.
  - (NSString*)stringByReplacingCharactersInRange: (NSRange)aRange withString: (NSString*)by;

  /// Returns a string created by replacing percent escape sequences in the receiver assuming that the resulting data represents characters in the specified encoding. Returns nil if the result is not a string in the specified encoding.
  - (NSString *_Nullable)stringByReplacingPercentEscapesUsingEncoding: (NSStringEncoding)e;

  /// First calls -stringByExpandingTildeInPath if necessary. Replaces path string by one in which path components representing symbolic links have been replaced by their referents. Removes a leading '/private' if the result is valid. If links cannot be resolved, returns an unmodified copy of the receiver.
  - (NSString*)stringByResolvingSymlinksInPath;

  /// Returns a standardised form of the receiver, with unnecessary parts removed, tilde characters expanded, and symbolic links resolved where possible. NB. Refers to the local filesystem to resolve symbolic links in absolute paths, and to expand tildes ... so this can't be used for general path manipulation. If the string is an invalid path, the unmodified receiver is returned. Uses -stringByExpandingTildeInPath to expand tilde expressions. Simplifies '//' and '/./' sequences and removes trailing '/' or '.'. For absolute paths, uses -stringByResolvingSymlinksInPath to resolve any links, then gets rid of '/../' sequences and removes any '/private' prefix.
  - (NSString*)stringByStandardizingPath;

  /// Return a string formed by removing characters from the ends of the receiver. Characters are removed only if they are in aSet. If the string consists entirely of characters in aSet, an empty string is returned. The aSet argument must not be nil.
  - (NSString*)stringByTrimmingCharactersInSet: (NSCharacterSet*)aSet;

  /// Returns an array of strings made by appending the values in paths to the receiver.
  - (NSArray*)stringsByAppendingPaths: (NSArray*)paths;

  /// Returns a substring of the receiver from character at the specified index to the end of the string. So, supplying an index of 3 would return a substring consisting of the entire string apart from the first three character (those would be at index 0, 1, and 2). If the supplied index is greater than or equal to the length of the receiver an exception is raised.
  - (NSString*)substringFromIndex: (NSUInteger)index;

  /// Returns a substring of the receiver from the start of the string to (but not including) the specified index position. So, supplying an index of 3 would return a substring consisting of the first three characters of the receiver. If the supplied index is greater than the length of the receiver an exception is raised.
  - (NSString*)substringToIndex: (NSUInteger)index;

  /// Returns a substring of the receiver containing the characters in aRange. If aRange specifies any character position not present in the receiver, an exception is raised. If aRange has a length of zero, an empty string is returned.
  - (NSString*)substringWithRange: (NSRange)aRange;

  /// Returns a copy of the receiver with all characters converted to uppercase.
  - (NSString*)uppercaseString;

  /// Writes contents out to file at filename, using the default C string encoding unless this would result in information loss, otherwise straight unicode. The ' atomically ' option if set will cause the contents to be written to a temp file, which is then closed and renamed to filename. Thus, an incomplete file at filename should never result.
  - (BOOL)writeToFile: (NSString*)filename atomically: (BOOL)useAuxiliaryFile;

  /// Writes contents out to file at filename, using the default C string encoding unless this would result in information loss, otherwise straight unicode. The ' atomically ' option if set will cause the contents to be written to a temp file, which is then closed and renamed to filename. Thus, an incomplete file at filename should never result. If there is a problem and error is not NULL, the cause of the problem is returned in *error.
  - (BOOL)writeToFile: (NSString*)path atomically: (BOOL)atomically encoding: (NSStringEncoding)enc error: (NSError**)error;

  /// Writes contents out to url, using the default C string encoding unless this would result in information loss, otherwise straight unicode. See [NSURLHandle-writeData:] on which URL types are supported. The ' atomically ' option is only heeded if the URL is a file:// URL; see -writeToFile:atomically: .
  - (BOOL)writeToURL: (NSURL*)url atomically: (BOOL)atomically;

  /// Writes contents out to url, using the default C string encoding unless this would result in information loss, otherwise straight unicode. See [NSURLHandle-writeData:] on which URL types are supported. The ' atomically ' option is only heeded if the URL is a file:// URL; see -writeToFile:atomically: . If there is a problem and error is not NULL, the cause of the problem is returned in *error.
  - (BOOL)writeToURL: (NSURL*)url atomically: (BOOL)atomically encoding: (NSStringEncoding)enc error: (NSError**)error;

@end
