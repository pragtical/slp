-- Returns an arbitrary value from the non-null input values.
CREATE FUNCTION any_value( anyelement ) RETURNS same as input type;

-- Collects all the input values, including nulls, into an array.
CREATE FUNCTION array_agg( anynonarray ORDER BY input_sort_columns ) RETURNS anyarray;

-- Concatenates all the input arrays into an array of one higher dimension. (The inputs must all have the same dimensionality, and cannot be empty or null.)
CREATE FUNCTION array_agg( anyarray ORDER BY input_sort_columns ) RETURNS anyarray;

-- Computes the average (arithmetic mean) of all the non-null input values.
CREATE FUNCTION avg( smallint ) RETURNS numeric;

-- Computes the average (arithmetic mean) of all the non-null input values.
CREATE FUNCTION avg( integer ) RETURNS numeric;

-- Computes the average (arithmetic mean) of all the non-null input values.
CREATE FUNCTION avg( bigint ) RETURNS numeric;

-- Computes the average (arithmetic mean) of all the non-null input values.
CREATE FUNCTION avg( numeric ) RETURNS numeric;

-- Computes the average (arithmetic mean) of all the non-null input values.
CREATE FUNCTION avg( real ) RETURNS double precision;

-- Computes the average (arithmetic mean) of all the non-null input values.
CREATE FUNCTION avg( double precision ) RETURNS double precision;

-- Computes the average (arithmetic mean) of all the non-null input values.
CREATE FUNCTION avg( interval ) RETURNS interval;

-- Computes the bitwise AND of all non-null input values.
CREATE FUNCTION bit_and( smallint ) RETURNS smallint;

-- Computes the bitwise AND of all non-null input values.
CREATE FUNCTION bit_and( integer ) RETURNS integer;

-- Computes the bitwise AND of all non-null input values.
CREATE FUNCTION bit_and( bigint ) RETURNS bigint;

-- Computes the bitwise AND of all non-null input values.
CREATE FUNCTION bit_and( bit ) RETURNS bit;

-- Computes the bitwise OR of all non-null input values.
CREATE FUNCTION bit_or( smallint ) RETURNS smallint;

-- Computes the bitwise OR of all non-null input values.
CREATE FUNCTION bit_or( integer ) RETURNS integer;

-- Computes the bitwise OR of all non-null input values.
CREATE FUNCTION bit_or( bigint ) RETURNS bigint;

-- Computes the bitwise OR of all non-null input values.
CREATE FUNCTION bit_or( bit ) RETURNS bit;

-- Computes the bitwise exclusive OR of all non-null input values. Can be useful as a checksum for an unordered set of values.
CREATE FUNCTION bit_xor( smallint ) RETURNS smallint;

-- Computes the bitwise exclusive OR of all non-null input values. Can be useful as a checksum for an unordered set of values.
CREATE FUNCTION bit_xor( integer ) RETURNS integer;

-- Computes the bitwise exclusive OR of all non-null input values. Can be useful as a checksum for an unordered set of values.
CREATE FUNCTION bit_xor( bigint ) RETURNS bigint;

-- Computes the bitwise exclusive OR of all non-null input values. Can be useful as a checksum for an unordered set of values.
CREATE FUNCTION bit_xor( bit ) RETURNS bit;

-- Returns true if all non-null input values are true, otherwise false.
CREATE FUNCTION bool_and( boolean ) RETURNS boolean;

-- Returns true if any non-null input value is true, otherwise false.
CREATE FUNCTION bool_or( boolean ) RETURNS boolean;

-- Computes the number of input rows.
CREATE FUNCTION count( * ) RETURNS bigint;

-- Computes the number of input rows in which the input value is not null.
CREATE FUNCTION count( "any" ) RETURNS bigint;

-- This is the SQL standard's equivalent to bool_and.
CREATE FUNCTION every( boolean ) RETURNS boolean;

-- Collects all the input values, including nulls, into a JSON array. Values are converted to JSON as per to_json or to_jsonb.
CREATE FUNCTION json_agg( anyelement ORDER BY input_sort_columns ) RETURNS json;

-- Collects all the input values, including nulls, into a JSON array. Values are converted to JSON as per to_json or to_jsonb.
CREATE FUNCTION jsonb_agg( anyelement ORDER BY input_sort_columns ) RETURNS jsonb;

-- Collects all the input values, skipping nulls, into a JSON array. Values are converted to JSON as per to_json or to_jsonb.
CREATE FUNCTION json_agg_strict( anyelement ) RETURNS json;

-- Collects all the input values, skipping nulls, into a JSON array. Values are converted to JSON as per to_json or to_jsonb.
CREATE FUNCTION jsonb_agg_strict( anyelement ) RETURNS jsonb;

-- Collects all the key/value pairs into a JSON object. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb. Values can be null, but keys cannot. If a key appears more than once, the json result keeps every pair, while the jsonb result keeps only the last value for that key.
CREATE FUNCTION json_object_agg( key "any", value "any" ORDER BY input_sort_columns ) RETURNS json;

-- Collects all the key/value pairs into a JSON object. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb. Values can be null, but keys cannot. If a key appears more than once, the json result keeps every pair, while the jsonb result keeps only the last value for that key.
CREATE FUNCTION jsonb_object_agg( key "any", value "any" ORDER BY input_sort_columns ) RETURNS jsonb;

-- Collects all the key/value pairs into a JSON object. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb. The key cannot be null. If the value is null then the pair is skipped. Duplicate keys are handled as for json_object_agg and jsonb_object_agg, after removing any pairs with null values.
CREATE FUNCTION json_object_agg_strict( key "any", value "any" ) RETURNS json;

-- Collects all the key/value pairs into a JSON object. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb. The key cannot be null. If the value is null then the pair is skipped. Duplicate keys are handled as for json_object_agg and jsonb_object_agg, after removing any pairs with null values.
CREATE FUNCTION jsonb_object_agg_strict( key "any", value "any" ) RETURNS jsonb;

-- Collects all the key/value pairs into a JSON object. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb. Values can be null, but keys cannot. If there is a duplicate key an error is thrown.
CREATE FUNCTION json_object_agg_unique( key "any", value "any" ) RETURNS json;

-- Collects all the key/value pairs into a JSON object. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb. Values can be null, but keys cannot. If there is a duplicate key an error is thrown.
CREATE FUNCTION jsonb_object_agg_unique( key "any", value "any" ) RETURNS jsonb;

-- Collects all the key/value pairs into a JSON object. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb. The key cannot be null. If the value is null then the pair is skipped. If there is a duplicate key (including pairs with null values) an error is thrown.
CREATE FUNCTION json_object_agg_unique_strict( key "any", value "any" ) RETURNS json;

-- Collects all the key/value pairs into a JSON object. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb. The key cannot be null. If the value is null then the pair is skipped. If there is a duplicate key (including pairs with null values) an error is thrown.
CREATE FUNCTION jsonb_object_agg_unique_strict( key "any", value "any" ) RETURNS jsonb;

-- Computes the maximum of the non-null input values. Available for any numeric, string, date/time, or enum type, as well as bytea, inet, interval, money, oid, oid8, pg_lsn, tid, xid8, and also arrays and composite types containing sortable data types.
CREATE FUNCTION max( see text ) RETURNS same as input type;

-- Computes the minimum of the non-null input values. Available for any numeric, string, date/time, or enum type, as well as bytea, inet, interval, money, oid, oid8, pg_lsn, tid, xid8, and also arrays and composite types containing sortable data types.
CREATE FUNCTION min( see text ) RETURNS same as input type;

-- Computes the union of the non-null input values.
CREATE FUNCTION range_agg( value anyrange ) RETURNS anymultirange;

-- Computes the union of the non-null input values.
CREATE FUNCTION range_agg( value anymultirange ) RETURNS anymultirange;

-- Computes the intersection of the non-null input values.
CREATE FUNCTION range_intersect_agg( value anyrange ) RETURNS anyrange;

-- Computes the intersection of the non-null input values.
CREATE FUNCTION range_intersect_agg( value anymultirange ) RETURNS anymultirange;

-- Concatenates the non-null input values into a string. Each value after the first is preceded by the corresponding delimiter (if it's not null).
CREATE FUNCTION string_agg( value text, delimiter text ) RETURNS text;

-- Concatenates the non-null input values into a string. Each value after the first is preceded by the corresponding delimiter (if it's not null).
CREATE FUNCTION string_agg( value bytea, delimiter bytea ORDER BY input_sort_columns ) RETURNS bytea;

-- Computes the sum of the non-null input values.
CREATE FUNCTION sum( smallint ) RETURNS bigint;

-- Computes the sum of the non-null input values.
CREATE FUNCTION sum( integer ) RETURNS bigint;

-- Computes the sum of the non-null input values.
CREATE FUNCTION sum( bigint ) RETURNS numeric;

-- Computes the sum of the non-null input values.
CREATE FUNCTION sum( numeric ) RETURNS numeric;

-- Computes the sum of the non-null input values.
CREATE FUNCTION sum( real ) RETURNS real;

-- Computes the sum of the non-null input values.
CREATE FUNCTION sum( double precision ) RETURNS double precision;

-- Computes the sum of the non-null input values.
CREATE FUNCTION sum( interval ) RETURNS interval;

-- Computes the sum of the non-null input values.
CREATE FUNCTION sum( money ) RETURNS money;

-- Concatenates the non-null XML input values (see Section 9.16.1.8).
CREATE FUNCTION xmlagg( xml ORDER BY input_sort_columns ) RETURNS xml;

-- Computes the correlation coefficient.
CREATE FUNCTION corr( Y double precision, X double precision ) RETURNS double precision;

-- Computes the population covariance.
CREATE FUNCTION covar_pop( Y double precision, X double precision ) RETURNS double precision;

-- Computes the sample covariance.
CREATE FUNCTION covar_samp( Y double precision, X double precision ) RETURNS double precision;

-- Computes the average of the independent variable, sum(X)/N.
CREATE FUNCTION regr_avgx( Y double precision, X double precision ) RETURNS double precision;

-- Computes the average of the dependent variable, sum(Y)/N.
CREATE FUNCTION regr_avgy( Y double precision, X double precision ) RETURNS double precision;

-- Computes the number of rows in which both inputs are non-null.
CREATE FUNCTION regr_count( Y double precision, X double precision ) RETURNS bigint;

-- Computes the y-intercept of the least-squares-fit linear equation determined by the (X, Y) pairs.
CREATE FUNCTION regr_intercept( Y double precision, X double precision ) RETURNS double precision;

-- Computes the square of the correlation coefficient.
CREATE FUNCTION regr_r2( Y double precision, X double precision ) RETURNS double precision;

-- Computes the slope of the least-squares-fit linear equation determined by the (X, Y) pairs.
CREATE FUNCTION regr_slope( Y double precision, X double precision ) RETURNS double precision;

-- Computes the “sum of squares” of the independent variable, sum(X^2) - sum(X)^2/N.
CREATE FUNCTION regr_sxx( Y double precision, X double precision ) RETURNS double precision;

-- Computes the “sum of products” of independent times dependent variables, sum(X*Y) - sum(X) * sum(Y)/N.
CREATE FUNCTION regr_sxy( Y double precision, X double precision ) RETURNS double precision;

-- Computes the “sum of squares” of the dependent variable, sum(Y^2) - sum(Y)^2/N.
CREATE FUNCTION regr_syy( Y double precision, X double precision ) RETURNS double precision;

-- This is a historical alias for stddev_samp.
CREATE FUNCTION stddev( numeric_type ) RETURNS double precision for real or double precision, otherwise numeric;

-- Computes the population standard deviation of the input values.
CREATE FUNCTION stddev_pop( numeric_type ) RETURNS double precision for real or double precision, otherwise numeric;

-- Computes the sample standard deviation of the input values.
CREATE FUNCTION stddev_samp( numeric_type ) RETURNS double precision for real or double precision, otherwise numeric;

-- This is a historical alias for var_samp.
CREATE FUNCTION variance( numeric_type ) RETURNS double precision for real or double precision, otherwise numeric;

-- Computes the population variance of the input values (square of the population standard deviation).
CREATE FUNCTION var_pop( numeric_type ) RETURNS double precision for real or double precision, otherwise numeric;

-- Computes the sample variance of the input values (square of the sample standard deviation).
CREATE FUNCTION var_samp( numeric_type ) RETURNS double precision for real or double precision, otherwise numeric;

-- Computes the mode, the most frequent value of the aggregated argument (arbitrarily choosing the first one if there are multiple equally-frequent values). The aggregated argument must be of a sortable type.
CREATE FUNCTION mode() RETURNS anyelement;

-- Computes the continuous percentile, a value corresponding to the specified fraction within the ordered set of aggregated argument values. This will interpolate between adjacent input items if needed.
CREATE FUNCTION percentile_cont( fraction double precision ) RETURNS double precision;

-- Computes the continuous percentile, a value corresponding to the specified fraction within the ordered set of aggregated argument values. This will interpolate between adjacent input items if needed.
CREATE FUNCTION percentile_cont( fraction double precision ) RETURNS interval;

-- Computes multiple continuous percentiles. The result is an array of the same dimensions as the fractions parameter, with each non-null element replaced by the (possibly interpolated) value corresponding to that percentile.
CREATE FUNCTION percentile_cont( fractions double precision[] ) RETURNS double precision[];

-- Computes multiple continuous percentiles. The result is an array of the same dimensions as the fractions parameter, with each non-null element replaced by the (possibly interpolated) value corresponding to that percentile.
CREATE FUNCTION percentile_cont( fractions double precision[] ) RETURNS interval[];

-- Computes the discrete percentile, the first value within the ordered set of aggregated argument values whose position in the ordering equals or exceeds the specified fraction. The aggregated argument must be of a sortable type.
CREATE FUNCTION percentile_disc( fraction double precision ) RETURNS anyelement;

-- Computes multiple discrete percentiles. The result is an array of the same dimensions as the fractions parameter, with each non-null element replaced by the input value corresponding to that percentile. The aggregated argument must be of a sortable type.
CREATE FUNCTION percentile_disc( fractions double precision[] ) RETURNS anyarray;

-- Computes the rank of the hypothetical row, with gaps; that is, the row number of the first row in its peer group.
CREATE FUNCTION rank( args ) RETURNS bigint;

-- Computes the rank of the hypothetical row, without gaps; this function effectively counts peer groups.
CREATE FUNCTION dense_rank( args ) RETURNS bigint;

-- Computes the relative rank of the hypothetical row, that is (rank - 1) / (total rows - 1). The value thus ranges from 0 to 1 inclusive.
CREATE FUNCTION percent_rank( args ) RETURNS double precision;

-- Computes the cumulative distribution, that is (number of rows preceding or peers with hypothetical row) / (total rows). The value thus ranges from 1/N to 1.
CREATE FUNCTION cume_dist( args ) RETURNS double precision;

-- Returns a bit mask indicating which GROUP BY expressions are not included in the current grouping set. Bits are assigned with the rightmost argument corresponding to the least-significant bit; each bit is 0 if the corresponding expression is included in the grouping criteria of the grouping set generating the current result row, and 1 if it is not included.
CREATE FUNCTION GROUPING( group_by_expression(s) ) RETURNS integer;
