-- Advances the sequence object to its next value and returns that value. This is done atomically: even if multiple sessions execute nextval concurrently, each will safely receive a distinct sequence value. If the sequence object has been created with default parameters, successive nextval calls will return successive values beginning with 1. Other behaviors can be obtained by using appropriate parameters in the CREATE SEQUENCE command.
CREATE FUNCTION nextval( regclass ) RETURNS bigint;

-- Sets the sequence object's current value, and optionally its is_called flag. 
CREATE FUNCTION setval( regclass, bigint [, boolean ] ) RETURNS bigint;

-- Returns the value most recently obtained by nextval for this sequence in the current session. (An error is reported if nextval has never been called for this sequence in this session.) Because this is returning a session-local value, it gives a predictable answer whether or not other sessions have executed nextval since the current session did.
CREATE FUNCTION currval( regclass ) RETURNS bigint;

-- Returns the value most recently returned by nextval in the current session. This function is identical to currval, except that instead of taking the sequence name as an argument it refers to whichever sequence nextval was most recently applied to in the current session. It is an error to call lastval if nextval has not yet been called in the current session.
CREATE FUNCTION lastval() RETURNS bigint;

-- Returns information about the sequence. 
CREATE FUNCTION pg_get_sequence_data( regclass ) RETURNS record ( last_value bigint, is_called bool, page_lsn pg_lsn );
