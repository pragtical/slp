-- Returns the number of the current row within its partition, counting from 1.
CREATE FUNCTION row_number() RETURNS bigint;

-- Returns the rank of the current row, with gaps; that is, the row_number of the first row in its peer group.
CREATE FUNCTION rank() RETURNS bigint;

-- Returns the rank of the current row, without gaps; this function effectively counts peer groups.
CREATE FUNCTION dense_rank() RETURNS bigint;

-- Returns the relative rank of the current row, that is (rank - 1) / (total partition rows - 1). The value thus ranges from 0 to 1 inclusive.
CREATE FUNCTION percent_rank() RETURNS double precision;

-- Returns the cumulative distribution, that is (number of partition rows preceding or peers with current row) / (total partition rows). The value thus ranges from 1/N to 1.
CREATE FUNCTION cume_dist() RETURNS double precision;

-- Returns an integer ranging from 1 to the argument value, dividing the partition as equally as possible.
CREATE FUNCTION ntile( num_buckets integer ) RETURNS integer;

-- Returns value evaluated at the row that is offset rows before the current row within the partition; if there is no such row, instead returns default (which must be of a type compatible with value). Both offset and default are evaluated with respect to the current row. If omitted, offset defaults to 1 and default to NULL.
CREATE FUNCTION lag( value anycompatible [, offset integer [, default anycompatible ]] ) RETURNS anycompatible;

-- Returns value evaluated at the row that is offset rows after the current row within the partition; if there is no such row, instead returns default (which must be of a type compatible with value). Both offset and default are evaluated with respect to the current row. If omitted, offset defaults to 1 and default to NULL.
CREATE FUNCTION lead( value anycompatible [, offset integer [, default anycompatible ]] ) RETURNS anycompatible;

-- Returns value evaluated at the row that is the first row of the window frame.
CREATE FUNCTION first_value( value anyelement ) RETURNS anyelement;

-- Returns value evaluated at the row that is the last row of the window frame.
CREATE FUNCTION last_value( value anyelement ) RETURNS anyelement;

-- Returns value evaluated at the row that is the n'th row of the window frame (counting from 1); returns NULL if there is no such row.
CREATE FUNCTION nth_value( value anyelement, n integer ) RETURNS anyelement;
