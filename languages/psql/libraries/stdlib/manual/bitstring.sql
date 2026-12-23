-- Returns the number of bits set in the bit string (also known as “popcount”).
-- `bit_count(B'10111') → 4`
CREATE FUNCTION bit_count( bit ) RETURNS bigint;

-- Returns number of bits in the bit string.
-- `bit_length(B'10111') → 5`
CREATE FUNCTION bit_length( bit ) RETURNS integer;

-- Returns number of bits in the bit string.
-- `length(B'10111') → 5`
CREATE FUNCTION length( bit ) RETURNS integer;

-- Returns number of bytes in the bit string.
-- `octet_length(B'1011111011') → 2`
CREATE FUNCTION octet_length( bit ) RETURNS integer;

-- Replaces the substring of bits that starts at the start'th bit and extends for count bits with newsubstring. If count is omitted, it defaults to the length of newsubstring.
-- `overlay(B'01010101010101010' PLACING B'11111' FROM 2 FOR 3) → 0111110101010101010`
CREATE FUNCTION overlay( bits bit PLACING newsubstring bit FROM start integer [ FOR count integer ] ) RETURNS bit;

-- Returns first starting index of the specified substring within bits, or zero if it's not present.
-- `position(B'010' IN B'000001101011') → 8`
CREATE FUNCTION position( substring bit IN bits bit ) RETURNS integer;

-- Extracts the substring of bits starting at the start'th bit if that is specified, and stopping after count bits if that is specified. Provide at least one of start and count.
-- `substring(B'110010111111' FROM 3 FOR 2) → 00`
CREATE FUNCTION substring( bits bit [ FROM start integer ] [ FOR count integer ] ) RETURNS bit;

-- Extracts n'th bit from bit string; the first (leftmost) bit is bit 0.
-- `get_bit(B'101010101010101010', 6) → 1`
CREATE FUNCTION get_bit( bits bit, n integer ) RETURNS integer;

-- Sets n'th bit in bit string to newvalue; the first (leftmost) bit is bit 0.
-- `set_bit(B'101010101010101010', 6, 0) → 101010001010101010`
CREATE FUNCTION set_bit( bits bit, n integer, newvalue integer ) RETURNS bit;
