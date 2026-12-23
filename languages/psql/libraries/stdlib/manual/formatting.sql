-- Converts time stamp to string according to the given format.
-- `to_char(timestamp '2002-04-20 17:31:12.66', 'HH12:MI:SS') → 05:31:12`
CREATE FUNCTION to_char( timestamp, text ) RETURNS text;

-- Converts time stamp to string according to the given format.
-- `to_char(timestamp '2002-04-20 17:31:12.66', 'HH12:MI:SS') → 05:31:12`
CREATE FUNCTION to_char( timestamp with time zone, text ) RETURNS text;

-- Converts interval to string according to the given format.
-- `to_char(interval '15h 2m 12s', 'HH24:MI:SS') → 15:02:12`
CREATE FUNCTION to_char( interval, text ) RETURNS text;

-- Converts number to string according to the given format; available for integer, bigint, numeric, real, double precision.
-- `to_char(125, '999') → 125`
CREATE FUNCTION to_char( numeric_type, text ) RETURNS text;

-- Converts string to date according to the given format.
-- `to_date('05 Dec 2000', 'DD Mon YYYY') → 2000-12-05`
CREATE FUNCTION to_date( text, text ) RETURNS date;

-- Converts string to numeric according to the given format.
-- `to_number('12,454.8-', '99G999D9S') → -12454.8`
CREATE FUNCTION to_number( text, text ) RETURNS numeric;

-- Converts string to time stamp according to the given format. (See also to_timestamp(double precision) in Table 9.33.)
-- `to_timestamp('05 Dec 2000', 'DD Mon YYYY') → 2000-12-05 00:00:00-05`
CREATE FUNCTION to_timestamp( text, text ) RETURNS timestamp with time zone;
