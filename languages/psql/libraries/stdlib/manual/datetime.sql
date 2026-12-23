-- Subtract arguments, producing a “symbolic” result that uses years and months, rather than just days
-- `age(timestamp '2001-04-10', timestamp '1957-06-13') → 43 years 9 mons 27 days`
CREATE FUNCTION age( timestamp, timestamp ) RETURNS interval;

-- Subtract argument from current_date (at midnight)
-- `age(timestamp '1957-06-13') → 62 years 6 mons 10 days`
CREATE FUNCTION age( timestamp ) RETURNS interval;

-- Current date and time (changes during statement execution); see Section 9.9.5
-- `clock_timestamp() → 2019-12-23 14:39:53.662522-05`
CREATE FUNCTION clock_timestamp( ) RETURNS timestamp with time zone;

-- Current time of day, with limited precision; see Section 9.9.5
-- `current_time(2) → 14:39:53.66-05`
CREATE FUNCTION current_time( integer ) RETURNS time with time zone;

-- Current date and time (start of current transaction), with limited precision; see Section 9.9.5
-- `current_timestamp(0) → 2019-12-23 14:39:53-05`
CREATE FUNCTION current_timestamp( integer ) RETURNS timestamp with time zone;

-- Add an interval to a timestamp with time zone, computing times of day and daylight-savings adjustments according to the time zone named by the third argument, or the current TimeZone setting if that is omitted. The form with two arguments is equivalent to the timestamp with time zone + interval operator.
-- `date_add('2021-10-31 00:00:00+02'::timestamptz, '1 day'::interval, 'Europe/Warsaw') → 2021-10-31 23:00:00+00`
CREATE FUNCTION date_add( timestamp with time zone, interval [, text ] ) RETURNS timestamp with time zone;

-- Bin input into specified interval aligned with specified origin; see Section 9.9.3
-- `date_bin('15 minutes', timestamp '2001-02-16 20:38:40', timestamp '2001-02-16 20:05:00') → 2001-02-16 20:35:00`
CREATE FUNCTION date_bin( interval, timestamp, timestamp ) RETURNS timestamp;

-- Get timestamp subfield (equivalent to extract); see Section 9.9.1
-- `date_part('hour', timestamp '2001-02-16 20:38:40') → 20`
CREATE FUNCTION date_part( text, timestamp ) RETURNS double precision;

-- Get interval subfield (equivalent to extract); see Section 9.9.1
-- `date_part('month', interval '2 years 3 months') → 3`
CREATE FUNCTION date_part( text, interval ) RETURNS double precision;

-- Subtract an interval from a timestamp with time zone, computing times of day and daylight-savings adjustments according to the time zone named by the third argument, or the current TimeZone setting if that is omitted. The form with two arguments is equivalent to the timestamp with time zone - interval operator.
-- `date_subtract('2021-11-01 00:00:00+01'::timestamptz, '1 day'::interval, 'Europe/Warsaw') → 2021-10-30 22:00:00+00`
CREATE FUNCTION date_subtract( timestamp with time zone, interval [, text ] ) RETURNS timestamp with time zone;

-- Truncate to specified precision; see Section 9.9.2
-- `date_trunc('hour', timestamp '2001-02-16 20:38:40') → 2001-02-16 20:00:00`
CREATE FUNCTION date_trunc( text, timestamp ) RETURNS timestamp;

-- Truncate to specified precision in the specified time zone; see Section 9.9.2
-- `date_trunc('day', timestamptz '2001-02-16 20:38:40+00', 'Australia/Sydney') → 2001-02-16 13:00:00+00`
CREATE FUNCTION date_trunc( text, timestamp with time zone, text ) RETURNS timestamp with time zone;

-- Truncate to specified precision; see Section 9.9.2
-- `date_trunc('hour', interval '2 days 3 hours 40 minutes') → 2 days 03:00:00`
CREATE FUNCTION date_trunc( text, interval ) RETURNS interval;

-- Get timestamp subfield; see Section 9.9.1
-- `extract(hour FROM timestamp '2001-02-16 20:38:40') → 20`
CREATE FUNCTION extract( field FROM timestamp ) RETURNS numeric;

-- Get interval subfield; see Section 9.9.1
-- `extract(month FROM interval '2 years 3 months') → 3`
CREATE FUNCTION extract( field FROM interval ) RETURNS numeric;

-- Test for finite date (not +/-infinity)
-- `isfinite(date '2001-02-16') → true`
CREATE FUNCTION isfinite( date ) RETURNS boolean;

-- Test for finite timestamp (not +/-infinity)
-- `isfinite(timestamp 'infinity') → false`
CREATE FUNCTION isfinite( timestamp ) RETURNS boolean;

-- Test for finite interval (not +/-infinity)
-- `isfinite(interval '4 hours') → true`
CREATE FUNCTION isfinite( interval ) RETURNS boolean;

-- Adjust interval, converting 30-day time periods to months
-- `justify_days(interval '1 year 65 days') → 1 year 2 mons 5 days`
CREATE FUNCTION justify_days( interval ) RETURNS interval;

-- Adjust interval, converting 24-hour time periods to days
-- `justify_hours(interval '50 hours 10 minutes') → 2 days 02:10:00`
CREATE FUNCTION justify_hours( interval ) RETURNS interval;

-- Adjust interval using justify_days and justify_hours, with additional sign adjustments
-- `justify_interval(interval '1 mon -1 hour') → 29 days 23:00:00`
CREATE FUNCTION justify_interval( interval ) RETURNS interval;

-- Current time of day, with limited precision; see Section 9.9.5
-- `localtime(0) → 14:39:53`
CREATE FUNCTION localtime( integer ) RETURNS time;

-- Current date and time (start of current transaction), with limited precision; see Section 9.9.5
-- `localtimestamp(2) → 2019-12-23 14:39:53.66`
CREATE FUNCTION localtimestamp( integer ) RETURNS timestamp;

-- Create date from year, month and day fields (negative years signify BC)
-- `make_date(2013, 7, 15) → 2013-07-15`
CREATE FUNCTION make_date( year int, month int, day int ) RETURNS date;

-- Create interval from years, months, weeks, days, hours, minutes and seconds fields, each of which can default to zero
-- `make_interval(days => 10) → 10 days`
CREATE FUNCTION make_interval( [ years int [, months int [, weeks int [, days int [, hours int [, mins int [, secs double precision ]]]]]]] ) RETURNS interval;

-- Create time from hour, minute and seconds fields
-- `make_time(8, 15, 23.5) → 08:15:23.5`
CREATE FUNCTION make_time( hour int, min int, sec double precision ) RETURNS time;

-- Create timestamp from year, month, day, hour, minute and seconds fields (negative years signify BC)
-- `make_timestamp(2013, 7, 15, 8, 15, 23.5) → 2013-07-15 08:15:23.5`
CREATE FUNCTION make_timestamp( year int, month int, mday int, hour int, min int, sec double precision ) RETURNS timestamp;

-- Create timestamp with time zone from year, month, day, hour, minute and seconds fields (negative years signify BC). If timezone is not specified, the current time zone is used; the examples assume the session time zone is Europe/London
-- `make_timestamptz(2013, 7, 15, 8, 15, 23.5) → 2013-07-15 08:15:23.5+01`
CREATE FUNCTION make_timestamptz( year int, month int, mday int, hour int, min int, sec double precision [, timezone text ] ) RETURNS timestamp with time zone;

-- Current date and time (start of current transaction); see Section 9.9.5
-- `now() → 2019-12-23 14:39:53.662522-05`
CREATE FUNCTION now( ) RETURNS timestamp with time zone;

-- Returns a random value in the range min <= x <= max.
-- `random('1979-02-08'::date,'2025-07-03'::date) → 1983-04-21`
CREATE FUNCTION random( min date, max date ) RETURNS date;

-- Returns a random value in the range min <= x <= max.
-- `random('1979-02-08'::date,'2025-07-03'::date) → 1983-04-21`
CREATE FUNCTION random( min timestamp, max timestamp ) RETURNS timestamp;

-- Returns a random value in the range min <= x <= max.
-- `random('1979-02-08'::date,'2025-07-03'::date) → 1983-04-21`
CREATE FUNCTION random( min timestamptz, max timestamptz ) RETURNS timestamptz;

-- Current date and time (start of current statement); see Section 9.9.5
-- `statement_timestamp() → 2019-12-23 14:39:53.662522-05`
CREATE FUNCTION statement_timestamp( ) RETURNS timestamp with time zone;

-- Current date and time (like clock_timestamp, but as a text string); see Section 9.9.5
-- `timeofday() → Mon Dec 23 14:39:53.662522 2019 EST`
CREATE FUNCTION timeofday( ) RETURNS text;

-- Current date and time (start of current transaction); see Section 9.9.5
-- `transaction_timestamp() → 2019-12-23 14:39:53.662522-05`
CREATE FUNCTION transaction_timestamp( ) RETURNS timestamp with time zone;

-- Convert Unix epoch (seconds since 1970-01-01 00:00:00+00) to timestamp with time zone
-- `to_timestamp(1284352323) → 2010-09-13 04:32:03+00`
CREATE FUNCTION to_timestamp( double precision ) RETURNS timestamp with time zone;
