-- Extracts the lower bound of the range (NULL if the range is empty or has no lower bound).
-- `lower(numrange(1.1,2.2)) → 1.1`
CREATE FUNCTION lower( anyrange ) RETURNS anyelement;

-- Extracts the upper bound of the range (NULL if the range is empty or has no upper bound).
-- `upper(numrange(1.1,2.2)) → 2.2`
CREATE FUNCTION upper( anyrange ) RETURNS anyelement;

-- Is the range empty?
-- `isempty(numrange(1.1,2.2)) → f`
CREATE FUNCTION isempty( anyrange ) RETURNS boolean;

-- Is the range's lower bound inclusive?
-- `lower_inc(numrange(1.1,2.2)) → t`
CREATE FUNCTION lower_inc( anyrange ) RETURNS boolean;

-- Is the range's upper bound inclusive?
-- `upper_inc(numrange(1.1,2.2)) → f`
CREATE FUNCTION upper_inc( anyrange ) RETURNS boolean;

-- Does the range have no lower bound? (A lower bound of -Infinity returns false.)
-- `lower_inf('(,)'::daterange) → t`
CREATE FUNCTION lower_inf( anyrange ) RETURNS boolean;

-- Does the range have no upper bound? (An upper bound of Infinity returns false.)
-- `upper_inf('(,)'::daterange) → t`
CREATE FUNCTION upper_inf( anyrange ) RETURNS boolean;

-- Computes the smallest range that includes both of the given ranges.
-- `range_merge('[1,2)'::int4range, '[3,4)'::int4range) → [1,4)`
CREATE FUNCTION range_merge( anyrange, anyrange ) RETURNS anyrange;

-- Returns the non-empty range(s) remaining after subtracting the second range from the first. One row is returned for each range, so if the second range splits the first into two parts, there will be two results. If the subtraction yields an empty range, no rows are returned.
-- `range_minus_multi('[0,10)'::int4range, '[3,4)'::int4range) →`
CREATE FUNCTION range_minus_multi( anyrange, anyrange ) RETURNS setof anyrange;

-- Extracts the lower bound of the multirange (NULL if the multirange is empty or has no lower bound).
-- `lower('{[1.1,2.2)}'::nummultirange) → 1.1`
CREATE FUNCTION lower( anymultirange ) RETURNS anyelement;

-- Extracts the upper bound of the multirange (NULL if the multirange is empty or has no upper bound).
-- `upper('{[1.1,2.2)}'::nummultirange) → 2.2`
CREATE FUNCTION upper( anymultirange ) RETURNS anyelement;

-- Is the multirange empty?
-- `isempty('{[1.1,2.2)}'::nummultirange) → f`
CREATE FUNCTION isempty( anymultirange ) RETURNS boolean;

-- Is the multirange's lower bound inclusive?
-- `lower_inc('{[1.1,2.2)}'::nummultirange) → t`
CREATE FUNCTION lower_inc( anymultirange ) RETURNS boolean;

-- Is the multirange's upper bound inclusive?
-- `upper_inc('{[1.1,2.2)}'::nummultirange) → f`
CREATE FUNCTION upper_inc( anymultirange ) RETURNS boolean;

-- Does the multirange have no lower bound? (A lower bound of -Infinity returns false.)
-- `lower_inf('{(,)}'::datemultirange) → t`
CREATE FUNCTION lower_inf( anymultirange ) RETURNS boolean;

-- Does the multirange have no upper bound? (An upper bound of Infinity returns false.)
-- `upper_inf('{(,)}'::datemultirange) → t`
CREATE FUNCTION upper_inf( anymultirange ) RETURNS boolean;

-- Computes the smallest range that includes the entire multirange.
-- `range_merge('{[1,2), [3,4)}'::int4multirange) → [1,4)`
CREATE FUNCTION range_merge( anymultirange ) RETURNS anyrange;

-- Returns a multirange containing just the given range.
-- `multirange('[1,2)'::int4range) → {[1,2)}`
CREATE FUNCTION multirange( anyrange ) RETURNS anymultirange;

-- Expands a multirange into a set of ranges in ascending order.
-- `unnest('{[1,2), [3,4)}'::int4multirange) →`
CREATE FUNCTION unnest( anymultirange ) RETURNS setof anyrange;

-- Returns the non-empty multirange(s) remaining after subtracting the second multirange from the first. If the subtraction yields an empty multirange, no rows are returned. Two rows are never returned, because a single multirange can always accommodate any result.
-- `multirange_minus_multi('{[0,10)}'::int4multirange, '{[3,4)}'::int4multirange) → {[0,3), [4,10)}`
CREATE FUNCTION multirange_minus_multi( anymultirange, anymultirange ) RETURNS setof anymultirange;
