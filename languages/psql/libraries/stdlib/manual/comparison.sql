-- Checks if the input is the null value, generating an error if so; otherwise, returns the input.
-- `error_on_null(42) → 42`
CREATE FUNCTION error_on_null( anyelement ) RETURNS anyelement;

-- Returns the number of non-null arguments.
-- `num_nonnulls(1, NULL, 2) → 2`
CREATE FUNCTION num_nonnulls( VARIADIC "any" ) RETURNS integer;

-- Returns the number of null arguments.
-- `num_nulls(1, NULL, 2) → 1`
CREATE FUNCTION num_nulls( VARIADIC "any" ) RETURNS integer;
