-- Absolute value
-- `abs(-17.4) → 17.4`
CREATE FUNCTION abs( numeric_type ) RETURNS numeric_type;

-- Use `cbrt( double precision )` to obtain `double precision`.
-- `cbrt(64.0) → 4`
CREATE FUNCTION cbrt( double precision ) RETURNS double precision;

-- Nearest integer greater than or equal to argument
-- `ceil(42.2) → 43`
CREATE FUNCTION ceil( numeric ) RETURNS numeric;

-- Nearest integer greater than or equal to argument
-- `ceil(42.2) → 43`
CREATE FUNCTION ceil( double precision ) RETURNS double precision;

-- Nearest integer greater than or equal to argument (same as ceil)
-- `ceiling(95.3) → 96`
CREATE FUNCTION ceiling( numeric ) RETURNS numeric;

-- Nearest integer greater than or equal to argument (same as ceil)
-- `ceiling(95.3) → 96`
CREATE FUNCTION ceiling( double precision ) RETURNS double precision;

-- Converts radians to degrees
-- `degrees(0.5) → 28.64788975654116`
CREATE FUNCTION degrees( double precision ) RETURNS double precision;

-- Integer quotient of y/x (truncates towards zero)
-- `div(9, 4) → 2`
CREATE FUNCTION div( y numeric, x numeric ) RETURNS numeric;

-- Error function
-- `erf(1.0) → 0.8427007929497149`
CREATE FUNCTION erf( double precision ) RETURNS double precision;

-- Complementary error function (1 - erf(x), without loss of precision for large inputs)
-- `erfc(1.0) → 0.15729920705028513`
CREATE FUNCTION erfc( double precision ) RETURNS double precision;

-- Exponential (e raised to the given power)
-- `exp(1.0) → 2.7182818284590452`
CREATE FUNCTION exp( numeric ) RETURNS numeric;

-- Exponential (e raised to the given power)
-- `exp(1.0) → 2.7182818284590452`
CREATE FUNCTION exp( double precision ) RETURNS double precision;

-- Use `factorial( bigint )` to obtain `numeric`.
-- `factorial(5) → 120`
CREATE FUNCTION factorial( bigint ) RETURNS numeric;

-- Nearest integer less than or equal to argument
-- `floor(42.8) → 42`
CREATE FUNCTION floor( numeric ) RETURNS numeric;

-- Nearest integer less than or equal to argument
-- `floor(42.8) → 42`
CREATE FUNCTION floor( double precision ) RETURNS double precision;

-- Gamma function
-- `gamma(0.5) → 1.772453850905516`
CREATE FUNCTION gamma( double precision ) RETURNS double precision;

-- Greatest common divisor (the largest positive number that divides both inputs with no remainder); returns 0 if both inputs are zero; available for integer, bigint, and numeric
-- `gcd(1071, 462) → 21`
CREATE FUNCTION gcd( numeric_type, numeric_type ) RETURNS numeric_type;

-- Least common multiple (the smallest strictly positive number that is an integral multiple of both inputs); returns 0 if either input is zero; available for integer, bigint, and numeric
-- `lcm(1071, 462) → 23562`
CREATE FUNCTION lcm( numeric_type, numeric_type ) RETURNS numeric_type;

-- Natural logarithm of the absolute value of the gamma function
-- `lgamma(1000) → 5905.220423209181`
CREATE FUNCTION lgamma( double precision ) RETURNS double precision;

-- Natural logarithm
-- `ln(2.0) → 0.6931471805599453`
CREATE FUNCTION ln( numeric ) RETURNS numeric;

-- Natural logarithm
-- `ln(2.0) → 0.6931471805599453`
CREATE FUNCTION ln( double precision ) RETURNS double precision;

-- Base 10 logarithm
-- `log(100) → 2`
CREATE FUNCTION log( numeric ) RETURNS numeric;

-- Base 10 logarithm
-- `log(100) → 2`
CREATE FUNCTION log( double precision ) RETURNS double precision;

-- Base 10 logarithm (same as log)
-- `log10(1000) → 3`
CREATE FUNCTION log10( numeric ) RETURNS numeric;

-- Base 10 logarithm (same as log)
-- `log10(1000) → 3`
CREATE FUNCTION log10( double precision ) RETURNS double precision;

-- Logarithm of x to base b
-- `log(2.0, 64.0) → 6.0000000000000000`
CREATE FUNCTION log( b numeric, x numeric ) RETURNS numeric;

-- Minimum scale (number of fractional decimal digits) needed to represent the supplied value precisely
-- `min_scale(8.4100) → 2`
CREATE FUNCTION min_scale( numeric ) RETURNS integer;

-- Remainder of y/x; available for smallint, integer, bigint, and numeric
-- `mod(9, 4) → 1`
CREATE FUNCTION mod( y numeric_type, x numeric_type ) RETURNS numeric_type;

-- Approximate value of π
-- `pi() → 3.141592653589793`
CREATE FUNCTION pi( ) RETURNS double precision;

-- a raised to the power of b
-- `power(9, 3) → 729`
CREATE FUNCTION power( a numeric, b numeric ) RETURNS numeric;

-- a raised to the power of b
-- `power(9, 3) → 729`
CREATE FUNCTION power( a double precision, b double precision ) RETURNS double precision;

-- Converts degrees to radians
-- `radians(45.0) → 0.7853981633974483`
CREATE FUNCTION radians( double precision ) RETURNS double precision;

-- Rounds to nearest integer. For numeric, ties are broken by rounding away from zero. For double precision, the tie-breaking behavior is platform dependent, but “round to nearest even” is the most common rule.
-- `round(42.4) → 42`
CREATE FUNCTION round( numeric ) RETURNS numeric;

-- Rounds to nearest integer. For numeric, ties are broken by rounding away from zero. For double precision, the tie-breaking behavior is platform dependent, but “round to nearest even” is the most common rule.
-- `round(42.4) → 42`
CREATE FUNCTION round( double precision ) RETURNS double precision;

-- Rounds v to s decimal places. Ties are broken by rounding away from zero.
-- `round(42.4382, 2) → 42.44`
CREATE FUNCTION round( v numeric, s integer ) RETURNS numeric;

-- Scale of the argument (the number of decimal digits in the fractional part)
-- `scale(8.4100) → 4`
CREATE FUNCTION scale( numeric ) RETURNS integer;

-- Sign of the argument (-1, 0, or +1)
-- `sign(-8.4) → -1`
CREATE FUNCTION sign( numeric ) RETURNS numeric;

-- Sign of the argument (-1, 0, or +1)
-- `sign(-8.4) → -1`
CREATE FUNCTION sign( double precision ) RETURNS double precision;

-- Square root
-- `sqrt(2) → 1.4142135623730951`
CREATE FUNCTION sqrt( numeric ) RETURNS numeric;

-- Square root
-- `sqrt(2) → 1.4142135623730951`
CREATE FUNCTION sqrt( double precision ) RETURNS double precision;

-- Reduces the value's scale (number of fractional decimal digits) by removing trailing zeroes
-- `trim_scale(8.4100) → 8.41`
CREATE FUNCTION trim_scale( numeric ) RETURNS numeric;

-- Truncates to integer (towards zero)
-- `trunc(42.8) → 42`
CREATE FUNCTION trunc( numeric ) RETURNS numeric;

-- Truncates to integer (towards zero)
-- `trunc(42.8) → 42`
CREATE FUNCTION trunc( double precision ) RETURNS double precision;

-- Truncates v to s decimal places
-- `trunc(42.4382, 2) → 42.43`
CREATE FUNCTION trunc( v numeric, s integer ) RETURNS numeric;

-- Returns the number of the bucket in which operand falls in a histogram having count equal-width buckets spanning the range low to high. The buckets have inclusive lower bounds and exclusive upper bounds. Returns 0 for an input less than low, or count+1 for an input greater than or equal to high. If low > high, the behavior is mirror-reversed, with bucket 1 now being the one just below low, and the inclusive bounds now being on the upper side.
-- `width_bucket(5.35, 0.024, 10.06, 5) → 3`
CREATE FUNCTION width_bucket( operand numeric, low numeric, high numeric, count integer ) RETURNS integer;

-- Returns the number of the bucket in which operand falls in a histogram having count equal-width buckets spanning the range low to high. The buckets have inclusive lower bounds and exclusive upper bounds. Returns 0 for an input less than low, or count+1 for an input greater than or equal to high. If low > high, the behavior is mirror-reversed, with bucket 1 now being the one just below low, and the inclusive bounds now being on the upper side.
-- `width_bucket(5.35, 0.024, 10.06, 5) → 3`
CREATE FUNCTION width_bucket( operand double precision, low double precision, high double precision, count integer ) RETURNS integer;

-- Returns the number of the bucket in which operand falls given an array listing the inclusive lower bounds of the buckets. Returns 0 for an input less than the first lower bound. operand and the array elements can be of any type having standard comparison operators. The thresholds array must be sorted, smallest first, or unexpected results will be obtained.
-- `width_bucket(now(), array['yesterday', 'today', 'tomorrow']::timestamptz[]) → 2`
CREATE FUNCTION width_bucket( operand anycompatible, thresholds anycompatiblearray ) RETURNS integer;

-- Returns a random value in the range 0.0 <= x < 1.0
-- `random() → 0.897124072839091`
CREATE FUNCTION random( ) RETURNS double precision;

-- Returns a random value in the range min <= x <= max. For type numeric, the result will have the same number of fractional decimal digits as min or max, whichever has more.
-- `random(1, 10) → 7`
CREATE FUNCTION random( min integer, max integer ) RETURNS integer;

-- Returns a random value in the range min <= x <= max. For type numeric, the result will have the same number of fractional decimal digits as min or max, whichever has more.
-- `random(1, 10) → 7`
CREATE FUNCTION random( min bigint, max bigint ) RETURNS bigint;

-- Returns a random value in the range min <= x <= max. For type numeric, the result will have the same number of fractional decimal digits as min or max, whichever has more.
-- `random(1, 10) → 7`
CREATE FUNCTION random( min numeric, max numeric ) RETURNS numeric;

-- Returns a random value from the normal distribution with the given parameters; mean defaults to 0.0 and stddev defaults to 1.0
-- `random_normal(0.0, 1.0) → 0.051285419`
CREATE FUNCTION random_normal( [ mean double precision [, stddev double precision ]] ) RETURNS double precision;

-- Sets the seed for subsequent random() and random_normal() calls; argument must be between -1.0 and 1.0, inclusive
CREATE FUNCTION setseed( double precision ) RETURNS void;

-- Inverse cosine, result in radians
-- `acos(1) → 0`
CREATE FUNCTION acos( double precision ) RETURNS double precision;

-- Inverse cosine, result in degrees
-- `acosd(0.5) → 60`
CREATE FUNCTION acosd( double precision ) RETURNS double precision;

-- Inverse sine, result in radians
-- `asin(1) → 1.5707963267948966`
CREATE FUNCTION asin( double precision ) RETURNS double precision;

-- Inverse sine, result in degrees
-- `asind(0.5) → 30`
CREATE FUNCTION asind( double precision ) RETURNS double precision;

-- Inverse tangent, result in radians
-- `atan(1) → 0.7853981633974483`
CREATE FUNCTION atan( double precision ) RETURNS double precision;

-- Inverse tangent, result in degrees
-- `atand(1) → 45`
CREATE FUNCTION atand( double precision ) RETURNS double precision;

-- Inverse tangent of y/x, result in radians
-- `atan2(1, 0) → 1.5707963267948966`
CREATE FUNCTION atan2( y double precision, x double precision ) RETURNS double precision;

-- Inverse tangent of y/x, result in degrees
-- `atan2d(1, 0) → 90`
CREATE FUNCTION atan2d( y double precision, x double precision ) RETURNS double precision;

-- Cosine, argument in radians
-- `cos(0) → 1`
CREATE FUNCTION cos( double precision ) RETURNS double precision;

-- Cosine, argument in degrees
-- `cosd(60) → 0.5`
CREATE FUNCTION cosd( double precision ) RETURNS double precision;

-- Cotangent, argument in radians
-- `cot(0.5) → 1.830487721712452`
CREATE FUNCTION cot( double precision ) RETURNS double precision;

-- Cotangent, argument in degrees
-- `cotd(45) → 1`
CREATE FUNCTION cotd( double precision ) RETURNS double precision;

-- Sine, argument in radians
-- `sin(1) → 0.8414709848078965`
CREATE FUNCTION sin( double precision ) RETURNS double precision;

-- Sine, argument in degrees
-- `sind(30) → 0.5`
CREATE FUNCTION sind( double precision ) RETURNS double precision;

-- Tangent, argument in radians
-- `tan(1) → 1.5574077246549023`
CREATE FUNCTION tan( double precision ) RETURNS double precision;

-- Tangent, argument in degrees
-- `tand(45) → 1`
CREATE FUNCTION tand( double precision ) RETURNS double precision;

-- Hyperbolic sine
-- `sinh(1) → 1.1752011936438014`
CREATE FUNCTION sinh( double precision ) RETURNS double precision;

-- Hyperbolic cosine
-- `cosh(0) → 1`
CREATE FUNCTION cosh( double precision ) RETURNS double precision;

-- Hyperbolic tangent
-- `tanh(1) → 0.7615941559557649`
CREATE FUNCTION tanh( double precision ) RETURNS double precision;

-- Inverse hyperbolic sine
-- `asinh(1) → 0.881373587019543`
CREATE FUNCTION asinh( double precision ) RETURNS double precision;

-- Inverse hyperbolic cosine
-- `acosh(1) → 0`
CREATE FUNCTION acosh( double precision ) RETURNS double precision;

-- Inverse hyperbolic tangent
-- `atanh(0.5) → 0.5493061443340548`
CREATE FUNCTION atanh( double precision ) RETURNS double precision;
