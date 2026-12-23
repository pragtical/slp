-- Returns number of bits in the binary string (8 times the octet_length).
-- `bit_length('\x123456'::bytea) → 24`
CREATE FUNCTION bit_length( bytea ) RETURNS integer;

-- Removes the longest string containing only bytes appearing in bytesremoved from the start and end of bytes.
-- `btrim('\x1234567890'::bytea, '\x9012'::bytea) → \x345678`
CREATE FUNCTION btrim( bytes bytea, bytesremoved bytea ) RETURNS bytea;

-- Removes the longest string containing only bytes appearing in bytesremoved from the start of bytes.
-- `ltrim('\x1234567890'::bytea, '\x9012'::bytea) → \x34567890`
CREATE FUNCTION ltrim( bytes bytea, bytesremoved bytea ) RETURNS bytea;

-- Returns number of bytes in the binary string.
-- `octet_length('\x123456'::bytea) → 3`
CREATE FUNCTION octet_length( bytea ) RETURNS integer;

-- Replaces the substring of bytes that starts at the start'th byte and extends for count bytes with newsubstring. If count is omitted, it defaults to the length of newsubstring.
-- `overlay('\x1234567890'::bytea PLACING '\002\003'::bytea FROM 2 FOR 3) → \x12020390`
CREATE FUNCTION overlay( bytes bytea PLACING newsubstring bytea FROM start integer [ FOR count integer ] ) RETURNS bytea;

-- Returns first starting index of the specified substring within bytes, or zero if it's not present.
-- `position('\x5678'::bytea IN '\x1234567890'::bytea) → 3`
CREATE FUNCTION position( substring bytea IN bytes bytea ) RETURNS integer;

-- Removes the longest string containing only bytes appearing in bytesremoved from the end of bytes.
-- `rtrim('\x1234567890'::bytea, '\x9012'::bytea) → \x12345678`
CREATE FUNCTION rtrim( bytes bytea, bytesremoved bytea ) RETURNS bytea;

-- Extracts the substring of bytes starting at the start'th byte if that is specified, and stopping after count bytes if that is specified. Provide at least one of start and count.
-- `substring('\x1234567890'::bytea FROM 3 FOR 2) → \x5678`
CREATE FUNCTION substring( bytes bytea [ FROM start integer ] [ FOR count integer ] ) RETURNS bytea;

-- Removes the longest string containing only bytes appearing in bytesremoved from the start, end, or both ends (BOTH is the default) of bytes.
-- `trim('\x9012'::bytea from '\x1234567890'::bytea) → \x345678`
CREATE FUNCTION trim( [ LEADING | TRAILING | BOTH ] bytesremoved bytea FROM bytes bytea ) RETURNS bytea;

-- This is a non-standard syntax for trim().
-- `trim(both from '\x1234567890'::bytea, '\x9012'::bytea) → \x345678`
CREATE FUNCTION trim( [ LEADING | TRAILING | BOTH ] [ FROM ] bytes bytea, bytesremoved bytea ) RETURNS bytea;

-- Returns the number of bits set in the binary string (also known as “popcount”).
-- `bit_count('\x1234567890'::bytea) → 15`
CREATE FUNCTION bit_count( bytes bytea ) RETURNS bigint;

-- Computes the CRC-32 value of the binary string.
-- `crc32('abc'::bytea) → 891568578`
CREATE FUNCTION crc32( bytea ) RETURNS bigint;

-- Computes the CRC-32C value of the binary string.
-- `crc32c('abc'::bytea) → 910901175`
CREATE FUNCTION crc32c( bytea ) RETURNS bigint;

-- Extracts n'th bit from binary string.
-- `get_bit('\x1234567890'::bytea, 30) → 1`
CREATE FUNCTION get_bit( bytes bytea, n bigint ) RETURNS integer;

-- Extracts n'th byte from binary string.
-- `get_byte('\x1234567890'::bytea, 4) → 144`
CREATE FUNCTION get_byte( bytes bytea, n integer ) RETURNS integer;

-- Returns the number of bytes in the binary string.
-- `length('\x1234567890'::bytea) → 5`
CREATE FUNCTION length( bytea ) RETURNS integer;

-- Returns the number of characters in the binary string, assuming that it is text in the given encoding.
-- `length('jose'::bytea, 'UTF8') → 4`
CREATE FUNCTION length( bytes bytea, encoding name ) RETURNS integer;

-- Computes the MD5 hash of the binary string, with the result written in hexadecimal.
-- `md5('Th\000omas'::bytea) → 8ab2d3c9689aaf18​b4958c334c82d8b1`
CREATE FUNCTION md5( bytea ) RETURNS text;

-- Reverses the order of the bytes in the binary string.
-- `reverse('\xabcd'::bytea) → \xcdab`
CREATE FUNCTION reverse( bytea ) RETURNS bytea;

-- Sets n'th bit in binary string to newvalue.
-- `set_bit('\x1234567890'::bytea, 30, 0) → \x1234563890`
CREATE FUNCTION set_bit( bytes bytea, n bigint, newvalue integer ) RETURNS bytea;

-- Sets n'th byte in binary string to newvalue.
-- `set_byte('\x1234567890'::bytea, 4, 64) → \x1234567840`
CREATE FUNCTION set_byte( bytes bytea, n integer, newvalue integer ) RETURNS bytea;

-- Computes the SHA-224 hash of the binary string.
-- `sha224('abc'::bytea) → \x23097d223405d8228642a477bda2​55b32aadbce4bda0b3f7e36c9da7`
CREATE FUNCTION sha224( bytea ) RETURNS bytea;

-- Computes the SHA-256 hash of the binary string.
-- `sha256('abc'::bytea) → \xba7816bf8f01cfea414140de5dae2223​b00361a396177a9cb410ff61f20015ad`
CREATE FUNCTION sha256( bytea ) RETURNS bytea;

-- Computes the SHA-384 hash of the binary string.
-- `sha384('abc'::bytea) → \xcb00753f45a35e8bb5a03d699ac65007​272c32ab0eded1631a8b605a43ff5bed​8086072ba1e7cc2358baeca134c825a7`
CREATE FUNCTION sha384( bytea ) RETURNS bytea;

-- Computes the SHA-512 hash of the binary string.
-- `sha512('abc'::bytea) → \xddaf35a193617abacc417349ae204131​12e6fa4e89a97ea20a9eeee64b55d39a​2192992a274fc1a836ba3c23a3feebbd​454d4423643ce80e2a9ac94fa54ca49f`
CREATE FUNCTION sha512( bytea ) RETURNS bytea;

-- Extracts the substring of bytes starting at the start'th byte, and extending for count bytes if that is specified. (Same as substring(bytes from start for count).)
-- `substr('\x1234567890'::bytea, 3, 2) → \x5678`
CREATE FUNCTION substr( bytes bytea, start integer [, count integer ] ) RETURNS bytea;

-- Converts a binary string representing text in encoding src_encoding to a binary string in encoding dest_encoding (see Section 23.3.4 for available conversions).
-- `convert('text_in_utf8', 'UTF8', 'LATIN1') → \x746578745f696e5f75746638`
CREATE FUNCTION convert( bytes bytea, src_encoding name, dest_encoding name ) RETURNS bytea;

-- Converts a binary string representing text in encoding src_encoding to text in the database encoding (see Section 23.3.4 for available conversions).
-- `convert_from('text_in_utf8', 'UTF8') → text_in_utf8`
CREATE FUNCTION convert_from( bytes bytea, src_encoding name ) RETURNS text;

-- Converts a text string (in the database encoding) to a binary string encoded in encoding dest_encoding (see Section 23.3.4 for available conversions).
-- `convert_to('some_text', 'UTF8') → \x736f6d655f74657874`
CREATE FUNCTION convert_to( string text, dest_encoding name ) RETURNS bytea;

-- Encodes binary data into a textual representation; supported format values are: base32hex, base64, base64url, escape, hex.
-- `encode('123\000\001', 'base64') → MTIzAAE=`
CREATE FUNCTION encode( bytes bytea, format text ) RETURNS text;

-- Decodes binary data from a textual representation; supported format values are the same as for encode.
-- `decode('MTIzAAE=', 'base64') → \x3132330001`
CREATE FUNCTION decode( string text, format text ) RETURNS bytea;
