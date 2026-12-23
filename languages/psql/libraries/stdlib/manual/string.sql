-- Removes the longest string containing only characters in characters (a space by default) from the start and end of string.
-- `btrim('xyxtrimyyx', 'xyz') → trim`
CREATE FUNCTION btrim( string text [, characters text ] ) RETURNS text;

-- Returns number of bits in the string (8 times the octet_length).
-- `bit_length('jose') → 32`
CREATE FUNCTION bit_length( text ) RETURNS integer;

-- Returns number of characters in the string.
-- `char_length('josé') → 4`
CREATE FUNCTION char_length( text ) RETURNS integer;

-- Returns number of characters in the string.
CREATE FUNCTION character_length( text ) RETURNS integer;

-- Converts the string to all lower case, according to the rules of the database's locale.
-- `lower('TOM') → tom`
CREATE FUNCTION lower( text ) RETURNS text;

-- Extends the string to length length by prepending the characters fill (a space by default). If the string is already longer than length then it is truncated (on the right).
-- `lpad('hi', 5, 'xy') → xyxhi`
CREATE FUNCTION lpad( string text, length integer [, fill text ] ) RETURNS text;

-- Removes the longest string containing only characters in characters (a space by default) from the start of string.
-- `ltrim('zzzytest', 'xyz') → test`
CREATE FUNCTION ltrim( string text [, characters text ] ) RETURNS text;

-- Converts the string to the specified Unicode normalization form. The optional form key word specifies the form: NFC (the default), NFD, NFKC, or NFKD. This function can only be used when the server encoding is UTF8.
-- `normalize(U&'\0061\0308bc', NFC) → U&'\00E4bc'`
CREATE FUNCTION normalize( text [, form ] ) RETURNS text;

-- Returns number of bytes in the string.
-- `octet_length('josé') → 5 (if server encoding is UTF8)`
CREATE FUNCTION octet_length( text ) RETURNS integer;

-- Returns number of bytes in the string. Since this version of the function accepts type character directly, it will not strip trailing spaces.
-- `octet_length('abc '::character(4)) → 4`
CREATE FUNCTION octet_length( character ) RETURNS integer;

-- Replaces the substring of string that starts at the start'th character and extends for count characters with newsubstring. If count is omitted, it defaults to the length of newsubstring.
-- `overlay('Txxxxas' PLACING 'hom' FROM 2 FOR 4) → Thomas`
CREATE FUNCTION overlay( string text PLACING newsubstring text FROM start integer [ FOR count integer ] ) RETURNS text;

-- Returns first starting index of the specified substring within string, or zero if it's not present.
-- `position('om' IN 'Thomas') → 3`
CREATE FUNCTION position( substring text IN string text ) RETURNS integer;

-- Extends the string to length length by appending the characters fill (a space by default). If the string is already longer than length then it is truncated.
-- `rpad('hi', 5, 'xy') → hixyx`
CREATE FUNCTION rpad( string text, length integer [, fill text ] ) RETURNS text;

-- Removes the longest string containing only characters in characters (a space by default) from the end of string.
-- `rtrim('testxxzx', 'xyz') → test`
CREATE FUNCTION rtrim( string text [, characters text ] ) RETURNS text;

-- Extracts the substring of string starting at the start'th character if that is specified, and stopping after count characters if that is specified. Provide at least one of start and count.
-- `substring('Thomas' FROM 2 FOR 3) → hom`
CREATE FUNCTION substring( string text [ FROM start integer ] [ FOR count integer ] ) RETURNS text;

-- Extracts the first substring matching POSIX regular expression; see Section 9.7.3.1.1.
-- `substring('Thomas' FROM '...$') → mas`
CREATE FUNCTION substring( string text FROM pattern text ) RETURNS text;

-- Extracts the first substring matching SQL regular expression; see Section 9.7.2. The first form has been specified since SQL:2003; the second form was only in SQL:1999 and should be considered obsolete.
-- `substring('Thomas' SIMILAR '%#"o_a#"_' ESCAPE '#') → oma`
CREATE FUNCTION substring( string text SIMILAR pattern text ESCAPE escape text ) RETURNS text;

-- Extracts the first substring matching SQL regular expression; see Section 9.7.2. The first form has been specified since SQL:2003; the second form was only in SQL:1999 and should be considered obsolete.
-- `substring('Thomas' SIMILAR '%#"o_a#"_' ESCAPE '#') → oma`
CREATE FUNCTION substring( string text FROM pattern text FOR escape text ) RETURNS text;

-- Removes the longest string containing only characters in characters (a space by default) from the start, end, or both ends (BOTH is the default) of string.
-- `trim(both 'xyz' from 'yxTomxx') → Tom`
CREATE FUNCTION trim( [ LEADING | TRAILING | BOTH ] [ characters text ] FROM string text ) RETURNS text;

-- This is a non-standard syntax for trim().
-- `trim(both from 'yxTomxx', 'xyz') → Tom`
CREATE FUNCTION trim( [ LEADING | TRAILING | BOTH ] [ FROM ] string text [, characters text ] ) RETURNS text;

-- Returns true if all characters in the string are assigned Unicode codepoints; false otherwise. This function can only be used when the server encoding is UTF8.
CREATE FUNCTION unicode_assigned( text ) RETURNS boolean;

-- Converts the string to all upper case, according to the rules of the database's locale.
-- `upper('tom') → TOM`
CREATE FUNCTION upper( text ) RETURNS text;

-- Returns the numeric code of the first character of the argument. In UTF8 encoding, returns the Unicode code point of the character. In other multibyte encodings, the argument must be an ASCII character.
-- `ascii('x') → 120`
CREATE FUNCTION ascii( text ) RETURNS integer;

-- Returns the character with the given code. In UTF8 encoding the argument is treated as a Unicode code point. In other multibyte encodings the argument must designate an ASCII character. chr(0) is disallowed because text data types cannot store that character.
-- `chr(65) → A`
CREATE FUNCTION chr( integer ) RETURNS text;

-- Concatenates the text representations of all the arguments. NULL arguments are ignored.
-- `concat('abcde', 2, NULL, 22) → abcde222`
CREATE FUNCTION concat( val1 "any" [, val2 "any" [, ...] ] ) RETURNS text;

-- Concatenates all but the first argument, with separators. The first argument is used as the separator string, and should not be NULL. Other NULL arguments are ignored.
-- `concat_ws(',', 'abcde', 2, NULL, 22) → abcde,2,22`
CREATE FUNCTION concat_ws( sep text, val1 "any" [, val2 "any" [, ...] ] ) RETURNS text;

-- Formats arguments according to a format string; see Section 9.4.1. This function is similar to the C function sprintf.
-- `format('Hello %s, %1$s', 'World') → Hello World, World`
CREATE FUNCTION format( formatstr text [, formatarg "any" [, ...] ] ) RETURNS text;

-- Converts the first letter of each word to upper case (or title case if the letter is a digraph and locale is ICU or builtin PG_UNICODE_FAST) and the rest to lower case. When using the libc or builtin locale provider, words are sequences of alphanumeric characters separated by non-alphanumeric characters; when using the ICU locale provider, words are separated according to u_strToTitle ICU function.
-- `initcap('hi THOMAS') → Hi Thomas`
CREATE FUNCTION initcap( text ) RETURNS text;

-- Performs case folding of the input string according to the collation. Case folding is similar to case conversion, but the purpose of case folding is to facilitate case-insensitive matching of strings, whereas the purpose of case conversion is to convert to a particular cased form. This function can only be used when the server encoding is UTF8.
CREATE FUNCTION casefold( text ) RETURNS text;

-- Returns first n characters in the string, or when n is negative, returns all but last |n| characters.
-- `left('abcde', 2) → ab`
CREATE FUNCTION left( string text, n integer ) RETURNS text;

-- Returns the number of characters in the string.
-- `length('jose') → 4`
CREATE FUNCTION length( text ) RETURNS integer;

-- Computes the MD5 hash of the argument, with the result written in hexadecimal.
-- `md5('abc') → 900150983cd24fb0​d6963f7d28e17f72`
CREATE FUNCTION md5( text ) RETURNS text;

-- Splits the qualified identifier str into an array of identifiers, removing any quoting of individual identifiers. By default, extra characters after the last identifier are considered an error; but if the second parameter is false, then such extra characters are ignored. (This behavior is useful for parsing names for objects like functions.) Note that this function does not truncate over-length identifiers. If you want truncation you can cast the result to name[].
-- `parse_ident('"SomeSchema".someTable') → {SomeSchema,sometable}`
CREATE FUNCTION parse_ident( str text [, strict boolean DEFAULT true ] ) RETURNS text[];

-- Returns current client encoding name.
-- `pg_client_encoding() → UTF8`
CREATE FUNCTION pg_client_encoding( ) RETURNS name;

-- Returns the given string suitably quoted to be used as an identifier in an SQL statement string. Quotes are added only if necessary (i.e., if the string contains non-identifier characters or would be case-folded). Embedded quotes are properly doubled. See also Example 41.1.
-- `quote_ident('Foo bar') → "Foo bar"`
CREATE FUNCTION quote_ident( text ) RETURNS text;

-- Returns the given string suitably quoted to be used as a string literal in an SQL statement string. Embedded single-quotes and backslashes are properly doubled. Note that quote_literal returns null on null input; if the argument might be null, quote_nullable is often more suitable. See also Example 41.1.
-- `quote_literal(E'O\'Reilly') → 'O''Reilly'`
CREATE FUNCTION quote_literal( text ) RETURNS text;

-- Converts the given value to text and then quotes it as a literal. Embedded single-quotes and backslashes are properly doubled.
-- `quote_literal(42.5) → '42.5'`
CREATE FUNCTION quote_literal( anyelement ) RETURNS text;

-- Returns the given string suitably quoted to be used as a string literal in an SQL statement string; or, if the argument is null, returns NULL. Embedded single-quotes and backslashes are properly doubled. See also Example 41.1.
-- `quote_nullable(NULL) → NULL`
CREATE FUNCTION quote_nullable( text ) RETURNS text;

-- Converts the given value to text and then quotes it as a literal; or, if the argument is null, returns NULL. Embedded single-quotes and backslashes are properly doubled.
-- `quote_nullable(42.5) → '42.5'`
CREATE FUNCTION quote_nullable( anyelement ) RETURNS text;

-- Returns the number of times the POSIX regular expression pattern matches in the string; see Section 9.7.3.1.2.
-- `regexp_count('123456789012', '\d\d\d', 2) → 3`
CREATE FUNCTION regexp_count( string text, pattern text [, start integer [, flags text ] ] ) RETURNS integer;

-- Returns the position within string where the N'th match of the POSIX regular expression pattern occurs, or zero if there is no such match; see Section 9.7.3.1.3.
-- `regexp_instr('ABCDEF', 'c(.)(..)', 1, 1, 0, 'i') → 3`
CREATE FUNCTION regexp_instr( string text, pattern text [, start integer [, N integer [, endoption integer [, flags text [, subexpr integer ] ] ] ] ] ) RETURNS integer;

-- Checks whether a match of the POSIX regular expression pattern occurs within string; see Section 9.7.3.1.4.
-- `regexp_like('Hello World', 'world$', 'i') → t`
CREATE FUNCTION regexp_like( string text, pattern text [, flags text ] ) RETURNS boolean;

-- Returns substrings within the first match of the POSIX regular expression pattern to the string; see Section 9.7.3.1.5.
-- `regexp_match('foobarbequebaz', '(bar)(beque)') → {bar,beque}`
CREATE FUNCTION regexp_match( string text, pattern text [, flags text ] ) RETURNS text[];

-- Returns substrings within the first match of the POSIX regular expression pattern to the string, or substrings within all such matches if the g flag is used; see Section 9.7.3.1.6.
-- `regexp_matches('foobarbequebaz', 'ba.', 'g') →`
CREATE FUNCTION regexp_matches( string text, pattern text [, flags text ] ) RETURNS setof text[];

-- Replaces the substring that is the first match to the POSIX regular expression pattern, or all such matches if the g flag is used; see Section 9.7.3.1.7.
-- `regexp_replace('Thomas', '.[mN]a.', 'M') → ThM`
CREATE FUNCTION regexp_replace( string text, pattern text, replacement text [, flags text ] ) RETURNS text;

-- Replaces the substring that is the N'th match to the POSIX regular expression pattern, or all such matches if N is zero, with the search beginning at the start'th character of string. If N is omitted, it defaults to 1. See Section 9.7.3.1.7.
-- `regexp_replace('Thomas', '.', 'X', 3, 2) → ThoXas`
CREATE FUNCTION regexp_replace( string text, pattern text, replacement text, start integer [, N integer [, flags text ] ] ) RETURNS text;

-- Splits string using a POSIX regular expression as the delimiter, producing an array of results; see Section 9.7.3.1.9.
-- `regexp_split_to_array('hello world', '\s+') → {hello,world}`
CREATE FUNCTION regexp_split_to_array( string text, pattern text [, flags text ] ) RETURNS text[];

-- Splits string using a POSIX regular expression as the delimiter, producing a set of results; see Section 9.7.3.1.8.
-- `regexp_split_to_table('hello world', '\s+') →`
CREATE FUNCTION regexp_split_to_table( string text, pattern text [, flags text ] ) RETURNS setof text;

-- Returns the substring within string that matches the N'th occurrence of the POSIX regular expression pattern, or NULL if there is no such match; see Section 9.7.3.1.10.
-- `regexp_substr('ABCDEF', 'c(.)(..)', 1, 1, 'i') → CDEF`
CREATE FUNCTION regexp_substr( string text, pattern text [, start integer [, N integer [, flags text [, subexpr integer ] ] ] ] ) RETURNS text;

-- Repeats string the specified number of times.
-- `repeat('Pg', 4) → PgPgPgPg`
CREATE FUNCTION repeat( string text, number integer ) RETURNS text;

-- Replaces all occurrences in string of substring from with substring to.
-- `replace('abcdefabcdef', 'cd', 'XX') → abXXefabXXef`
CREATE FUNCTION replace( string text, from text, to text ) RETURNS text;

-- Reverses the order of the characters in the string.
-- `reverse('abcde') → edcba`
CREATE FUNCTION reverse( text ) RETURNS text;

-- Returns last n characters in the string, or when n is negative, returns all but first |n| characters.
-- `right('abcde', 2) → de`
CREATE FUNCTION right( string text, n integer ) RETURNS text;

-- Splits string at occurrences of delimiter and returns the n'th field (counting from one), or when n is negative, returns the |n|'th-from-last field.
-- `split_part('abc~@~def~@~ghi', '~@~', 2) → def`
CREATE FUNCTION split_part( string text, delimiter text, n integer ) RETURNS text;

-- Returns true if string starts with prefix.
-- `starts_with('alphabet', 'alph') → t`
CREATE FUNCTION starts_with( string text, prefix text ) RETURNS boolean;

-- Splits the string at occurrences of delimiter and forms the resulting fields into a text array. If delimiter is NULL, each character in the string will become a separate element in the array. If delimiter is an empty string, then the string is treated as a single field. If null_string is supplied and is not NULL, fields matching that string are replaced by NULL. See also array_to_string.
-- `string_to_array('xx~~yy~~zz', '~~', 'yy') → {xx,NULL,zz}`
CREATE FUNCTION string_to_array( string text, delimiter text [, null_string text ] ) RETURNS text[];

-- Splits the string at occurrences of delimiter and returns the resulting fields as a set of text rows. If delimiter is NULL, each character in the string will become a separate row of the result. If delimiter is an empty string, then the string is treated as a single field. If null_string is supplied and is not NULL, fields matching that string are replaced by NULL.
-- `string_to_table('xx~^~yy~^~zz', '~^~', 'yy') →`
CREATE FUNCTION string_to_table( string text, delimiter text [, null_string text ] ) RETURNS setof text;

-- Returns first starting index of the specified substring within string, or zero if it's not present. (Same as position(substring in string), but note the reversed argument order.)
-- `strpos('high', 'ig') → 2`
CREATE FUNCTION strpos( string text, substring text ) RETURNS integer;

-- Extracts the substring of string starting at the start'th character, and extending for count characters if that is specified. (Same as substring(string from start for count).)
-- `substr('alphabet', 3) → phabet`
CREATE FUNCTION substr( string text, start integer [, count integer ] ) RETURNS text;

-- Converts string to ASCII from another encoding, which may be identified by name or number. If encoding is omitted the database encoding is assumed (which in practice is the only useful case). The conversion consists primarily of dropping accents. Conversion is only supported from LATIN1, LATIN2, LATIN9, and WIN1250 encodings. (See the unaccent module for another, more flexible solution.)
-- `to_ascii('Karél') → Karel`
CREATE FUNCTION to_ascii( string text ) RETURNS text;

-- Converts string to ASCII from another encoding, which may be identified by name or number. If encoding is omitted the database encoding is assumed (which in practice is the only useful case). The conversion consists primarily of dropping accents. Conversion is only supported from LATIN1, LATIN2, LATIN9, and WIN1250 encodings. (See the unaccent module for another, more flexible solution.)
-- `to_ascii('Karél') → Karel`
CREATE FUNCTION to_ascii( string text, encoding name ) RETURNS text;

-- Converts string to ASCII from another encoding, which may be identified by name or number. If encoding is omitted the database encoding is assumed (which in practice is the only useful case). The conversion consists primarily of dropping accents. Conversion is only supported from LATIN1, LATIN2, LATIN9, and WIN1250 encodings. (See the unaccent module for another, more flexible solution.)
-- `to_ascii('Karél') → Karel`
CREATE FUNCTION to_ascii( string text, encoding integer ) RETURNS text;

-- Converts the number to its equivalent two's complement binary representation.
-- `to_bin(2147483647) → 1111111111111111111111111111111`
CREATE FUNCTION to_bin( integer ) RETURNS text;

-- Converts the number to its equivalent two's complement binary representation.
-- `to_bin(2147483647) → 1111111111111111111111111111111`
CREATE FUNCTION to_bin( bigint ) RETURNS text;

-- Converts the number to its equivalent two's complement hexadecimal representation.
-- `to_hex(2147483647) → 7fffffff`
CREATE FUNCTION to_hex( integer ) RETURNS text;

-- Converts the number to its equivalent two's complement hexadecimal representation.
-- `to_hex(2147483647) → 7fffffff`
CREATE FUNCTION to_hex( bigint ) RETURNS text;

-- Converts the number to its equivalent two's complement octal representation.
-- `to_oct(2147483647) → 17777777777`
CREATE FUNCTION to_oct( integer ) RETURNS text;

-- Converts the number to its equivalent two's complement octal representation.
-- `to_oct(2147483647) → 17777777777`
CREATE FUNCTION to_oct( bigint ) RETURNS text;

-- Replaces each character in string that matches a character in the from set with the corresponding character in the to set. If from is longer than to, occurrences of the extra characters in from are deleted.
-- `translate('12345', '143', 'ax') → a2x5`
CREATE FUNCTION translate( string text, from text, to text ) RETURNS text;

-- Evaluate escaped Unicode characters in the argument. Unicode characters can be specified as \XXXX (4 hexadecimal digits), \+XXXXXX (6 hexadecimal digits), \uXXXX (4 hexadecimal digits), or \UXXXXXXXX (8 hexadecimal digits). To specify a backslash, write two backslashes. All other characters are taken literally.
-- `unistr('d\0061t\+000061') → data`
CREATE FUNCTION unistr( text ) RETURNS text;
