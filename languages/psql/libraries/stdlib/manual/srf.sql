-- Generates a series of values from start to stop, with a step size of step. step defaults to 1.
CREATE FUNCTION generate_series( start integer, stop integer [, step integer ] ) RETURNS setof integer;

-- Generates a series of values from start to stop, with a step size of step. step defaults to 1.
CREATE FUNCTION generate_series( start bigint, stop bigint [, step bigint ] ) RETURNS setof bigint;

-- Generates a series of values from start to stop, with a step size of step. step defaults to 1.
CREATE FUNCTION generate_series( start numeric, stop numeric [, step numeric ] ) RETURNS setof numeric;

-- Generates a series of values from start to stop, with a step size of step. In the timezone-aware form, times of day and daylight-savings adjustments are computed according to the time zone named by the timezone argument, or the current TimeZone setting if that is omitted.
CREATE FUNCTION generate_series( start timestamp, stop timestamp, step interval ) RETURNS setof timestamp;

-- Generates a series of values from start to stop, with a step size of step. In the timezone-aware form, times of day and daylight-savings adjustments are computed according to the time zone named by the timezone argument, or the current TimeZone setting if that is omitted.
CREATE FUNCTION generate_series( start timestamp with time zone, stop timestamp with time zone, step interval [, timezone text ] ) RETURNS setof timestamp with time zone;

-- Generates a series comprising the valid subscripts of the dim'th dimension of the given array.
CREATE FUNCTION generate_subscripts( array anyarray, dim integer ) RETURNS setof integer;

-- Generates a series comprising the valid subscripts of the dim'th dimension of the given array. When reverse is true, returns the series in reverse order.
CREATE FUNCTION generate_subscripts( array anyarray, dim integer, reverse boolean ) RETURNS setof integer;
