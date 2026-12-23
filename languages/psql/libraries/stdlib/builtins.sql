-- Return the arithmetic mean of non-null inputs.
CREATE FUNCTION avg(expression) RETURNS numeric;

-- Return the smallest non-null value.
CREATE FUNCTION min(expression) RETURNS anyelement;

-- Return the largest non-null value.
CREATE FUNCTION max(expression) RETURNS anyelement;

-- Gather the input rows into an array. Use `ORDER BY` inside the aggregate to control the order.
CREATE FUNCTION array_agg(expression) RETURNS anyarray;

-- Join non-null input values with the specified delimiter.
CREATE FUNCTION string_agg(value text, delimiter text) RETURNS text;

-- Build a JSONB object from alternating keys and values.
CREATE FUNCTION jsonb_build_object(VARIADIC args) RETURNS jsonb;

-- Expand a JSONB array into one row per element.
CREATE FUNCTION jsonb_array_elements(input jsonb) RETURNS setof jsonb;

-- Truncate a timestamp or interval to a unit such as `day`.
CREATE FUNCTION date_trunc(field text, source timestamp) RETURNS timestamp;

-- Join the text representations of the arguments, ignoring nulls.
CREATE FUNCTION concat(VARIADIC args) RETURNS text;

-- Get the requested field from delimited text. Positions start at one.
CREATE FUNCTION split_part(input text, delimiter text, field int) RETURNS text;

-- Substitute text for every occurrence of a substring.
CREATE FUNCTION replace(input text, from text, to text) RETURNS text;

-- Remove matching characters from both ends of a string.
CREATE FUNCTION btrim(input text, characters text) RETURNS text;

-- Get the first position of a substring, or zero when absent.
CREATE FUNCTION strpos(input text, substring text) RETURNS integer;

-- Number rows starting at one in each window partition.
CREATE FUNCTION row_number() RETURNS bigint;

-- Assign equal ranks to peers, leaving gaps before later ranks.
CREATE FUNCTION rank() RETURNS bigint;

-- Produce a set of values between the endpoints with the requested step.
CREATE FUNCTION generate_series(start integer, stop integer, step integer) RETURNS setof integer;

-- Round to the nearest value at the selected precision.
CREATE FUNCTION round(v numeric, s integer) RETURNS numeric;

-- Take the absolute value.
CREATE FUNCTION abs(x numeric) RETURNS numeric;

-- Count input rows with `count(*)` or non-null values with `count(expression)`.
CREATE FUNCTION count(expression) RETURNS bigint;

-- Add non-null input values. Empty input produces `NULL`.
CREATE FUNCTION sum(expression) RETURNS numeric;

-- Round to the nearest value at the selected precision.
CREATE FUNCTION round(value numeric) RETURNS numeric;

-- Convert text to lowercase according to the active locale.
CREATE FUNCTION lower(text) RETURNS text;

-- Convert text to uppercase according to the active locale.
CREATE FUNCTION upper(text) RETURNS text;

-- Count characters in a text value.
CREATE FUNCTION length(text) RETURNS integer;

-- Return the timestamp at the start of the current transaction.
CREATE FUNCTION now() RETURNS timestamp with time zone;

-- Join the text representations of the arguments, ignoring nulls.
CREATE FUNCTION concat(value, ...) RETURNS text;

-- Return the first non-null argument. Later arguments are evaluated only if needed.
CREATE FUNCTION coalesce(value, ...) RETURNS anycompatible;
