-- Extracts the block number from a tuple identifier.
-- `tid_block('(42,7)'::tid) → 42`
CREATE FUNCTION tid_block( tid ) RETURNS bigint;

-- Extracts the tuple offset within the block from a tuple identifier.
-- `tid_offset('(42,7)'::tid) → 7`
CREATE FUNCTION tid_offset( tid ) RETURNS integer;
