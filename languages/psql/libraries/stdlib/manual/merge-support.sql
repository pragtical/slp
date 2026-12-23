-- Returns the merge action command executed for the current row. This will be 'INSERT', 'UPDATE', or 'DELETE'.
CREATE FUNCTION merge_action( ) RETURNS text;
