-- Converts any SQL value to json or jsonb. Arrays and composites are converted recursively to arrays and objects (multidimensional arrays become arrays of arrays in JSON). Otherwise, if there is a cast from the SQL data type to json, the cast function will be used to perform the conversion;[a] otherwise, a scalar JSON value is produced. For any scalar other than a number, a Boolean, or a null value, the text representation will be used, with escaping as necessary to make it a valid JSON string value.
-- `to_json('Fred said "Hi."'::text) → "Fred said \"Hi.\""`
CREATE FUNCTION to_json( anyelement ) RETURNS json;

-- Converts any SQL value to json or jsonb. Arrays and composites are converted recursively to arrays and objects (multidimensional arrays become arrays of arrays in JSON). Otherwise, if there is a cast from the SQL data type to json, the cast function will be used to perform the conversion;[a] otherwise, a scalar JSON value is produced. For any scalar other than a number, a Boolean, or a null value, the text representation will be used, with escaping as necessary to make it a valid JSON string value.
-- `to_jsonb(row(42, 'Fred said "Hi."'::text)) → {"f1": 42, "f2": "Fred said \"Hi.\""}`
CREATE FUNCTION to_jsonb( anyelement ) RETURNS jsonb;

-- Converts an SQL array to a JSON array. The behavior is the same as to_json except that line feeds will be added between top-level array elements if the optional boolean parameter is true.
-- `array_to_json('{{1,5},{99,100}}'::int[]) → [[1,5],[99,100]]`
CREATE FUNCTION array_to_json( anyarray [, boolean ] ) RETURNS json;

-- Converts an SQL composite value to a JSON object. The behavior is the same as to_json except that line feeds will be added between top-level elements if the optional boolean parameter is true.
-- `row_to_json(row(1,'foo')) → {"f1":1,"f2":"foo"}`
CREATE FUNCTION row_to_json( record [, boolean ] ) RETURNS json;

-- Builds a possibly-heterogeneously-typed JSON array out of a variadic argument list. Each argument is converted as per to_json or to_jsonb.
-- `json_build_array(1, 2, 'foo', 4, 5) → [1, 2, "foo", 4, 5]`
CREATE FUNCTION json_build_array( VARIADIC "any" ) RETURNS json;

-- Builds a possibly-heterogeneously-typed JSON array out of a variadic argument list. Each argument is converted as per to_json or to_jsonb.
CREATE FUNCTION jsonb_build_array( VARIADIC "any" ) RETURNS jsonb;

-- Builds a JSON object out of a variadic argument list. By convention, the argument list consists of alternating keys and values. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb.
-- `json_build_object('foo', 1, 2, row(3,'bar')) → {"foo" : 1, "2" : {"f1":3,"f2":"bar"}}`
CREATE FUNCTION json_build_object( VARIADIC "any" ) RETURNS json;

-- Builds a JSON object out of a variadic argument list. By convention, the argument list consists of alternating keys and values. Key arguments are coerced to text; value arguments are converted as per to_json or to_jsonb.
CREATE FUNCTION jsonb_build_object( VARIADIC "any" ) RETURNS jsonb;

-- Builds a JSON object out of a text array. The array must have either exactly one dimension with an even number of members, in which case they are taken as alternating key/value pairs, or two dimensions such that each inner array has exactly two elements, which are taken as a key/value pair. All values are converted to JSON strings.
-- `json_object('{a, 1, b, "def", c, 3.5}') → {"a" : "1", "b" : "def", "c" : "3.5"}`
CREATE FUNCTION json_object( text[] ) RETURNS json;

-- Builds a JSON object out of a text array. The array must have either exactly one dimension with an even number of members, in which case they are taken as alternating key/value pairs, or two dimensions such that each inner array has exactly two elements, which are taken as a key/value pair. All values are converted to JSON strings.
CREATE FUNCTION jsonb_object( text[] ) RETURNS jsonb;

-- This form of json_object takes keys and values pairwise from separate text arrays. Otherwise it is identical to the one-argument form.
-- `json_object('{a,b}', '{1,2}') → {"a": "1", "b": "2"}`
CREATE FUNCTION json_object( keys text[], values text[] ) RETURNS json;

-- This form of json_object takes keys and values pairwise from separate text arrays. Otherwise it is identical to the one-argument form.
CREATE FUNCTION jsonb_object( keys text[], values text[] ) RETURNS jsonb;

-- Converts a given expression specified as text or bytea string (in UTF8 encoding) into a JSON value. If expression is NULL, an SQL null value is returned. If WITH UNIQUE is specified, the expression must not contain any duplicate object keys.
-- `json('{"a":123, "b":[true,"foo"], "a":"bar"}') → {"a":123, "b":[true,"foo"], "a":"bar"}`
CREATE FUNCTION json( expression [ FORMAT JSON [ ENCODING UTF8 ]] [ { WITH | WITHOUT } UNIQUE [ KEYS ]] ) RETURNS json;

-- Expands the top-level JSON array into a set of JSON values.
-- `SELECT * FROM json_array_elements('[1,true, [2,false]]') →`
CREATE FUNCTION json_array_elements( json ) RETURNS setof json;

-- Expands the top-level JSON array into a set of JSON values.
CREATE FUNCTION jsonb_array_elements( jsonb ) RETURNS setof jsonb;

-- Expands the top-level JSON array into a set of text values.
-- `SELECT * FROM json_array_elements_text('["foo", "bar"]') →`
CREATE FUNCTION json_array_elements_text( json ) RETURNS setof text;

-- Expands the top-level JSON array into a set of text values.
CREATE FUNCTION jsonb_array_elements_text( jsonb ) RETURNS setof text;

-- Returns the number of elements in the top-level JSON array.
-- `json_array_length('[1,2,3,{"f1":1,"f2":[5,6]},4]') → 5`
CREATE FUNCTION json_array_length( json ) RETURNS integer;

-- Returns the number of elements in the top-level JSON array.
-- `jsonb_array_length('[]') → 0`
CREATE FUNCTION jsonb_array_length( jsonb ) RETURNS integer;

-- Expands the top-level JSON object into a set of key/value pairs.
-- `SELECT * FROM json_each('{"a":"foo", "b":"bar"}') →`
CREATE FUNCTION json_each( json ) RETURNS setof record ( key text, value json );

-- Expands the top-level JSON object into a set of key/value pairs.
CREATE FUNCTION jsonb_each( jsonb ) RETURNS setof record ( key text, value jsonb );

-- Expands the top-level JSON object into a set of key/value pairs. The returned values will be of type text.
-- `SELECT * FROM json_each_text('{"a":"foo", "b":"bar"}') →`
CREATE FUNCTION json_each_text( json ) RETURNS setof record ( key text, value text );

-- Expands the top-level JSON object into a set of key/value pairs. The returned values will be of type text.
CREATE FUNCTION jsonb_each_text( jsonb ) RETURNS setof record ( key text, value text );

-- Extracts JSON sub-object at the specified path. (This is functionally equivalent to the #> operator, but writing the path out as a variadic list can be more convenient in some cases.)
-- `json_extract_path('{"f2":{"f3":1},"f4":{"f5":99,"f6":"foo"}}', 'f4', 'f6') → "foo"`
CREATE FUNCTION json_extract_path( from_json json, VARIADIC path_elems text[] ) RETURNS json;

-- Extracts JSON sub-object at the specified path. (This is functionally equivalent to the #> operator, but writing the path out as a variadic list can be more convenient in some cases.)
CREATE FUNCTION jsonb_extract_path( from_json jsonb, VARIADIC path_elems text[] ) RETURNS jsonb;

-- Extracts JSON sub-object at the specified path as text. (This is functionally equivalent to the #>> operator.)
-- `json_extract_path_text('{"f2":{"f3":1},"f4":{"f5":99,"f6":"foo"}}', 'f4', 'f6') → foo`
CREATE FUNCTION json_extract_path_text( from_json json, VARIADIC path_elems text[] ) RETURNS text;

-- Extracts JSON sub-object at the specified path as text. (This is functionally equivalent to the #>> operator.)
CREATE FUNCTION jsonb_extract_path_text( from_json jsonb, VARIADIC path_elems text[] ) RETURNS text;

-- Returns the set of keys in the top-level JSON object.
-- `SELECT * FROM json_object_keys('{"f1":"abc","f2":{"f3":"a", "f4":"b"}}') →`
CREATE FUNCTION json_object_keys( json ) RETURNS setof text;

-- Returns the set of keys in the top-level JSON object.
CREATE FUNCTION jsonb_object_keys( jsonb ) RETURNS setof text;

-- Expands the top-level JSON object to a row having the composite type of the base argument. The JSON object is scanned for fields whose names match column names of the output row type, and their values are inserted into those columns of the output. (Fields that do not correspond to any output column name are ignored.) In typical use, the value of base is just NULL, which means that any output columns that do not match any object field will be filled with nulls. However, if base isn't NULL then the values it contains will be used for unmatched columns.
-- `SELECT * FROM json_populate_record(NULL::myrowtype, '{"a": 1, "b": ["2", "a b"], "c": {"d": 4, "e": "a b c"}, "x": "foo"}') →`
CREATE FUNCTION json_populate_record( base anyelement, from_json json ) RETURNS anyelement;

-- Expands the top-level JSON object to a row having the composite type of the base argument. The JSON object is scanned for fields whose names match column names of the output row type, and their values are inserted into those columns of the output. (Fields that do not correspond to any output column name are ignored.) In typical use, the value of base is just NULL, which means that any output columns that do not match any object field will be filled with nulls. However, if base isn't NULL then the values it contains will be used for unmatched columns.
CREATE FUNCTION jsonb_populate_record( base anyelement, from_json jsonb ) RETURNS anyelement;

-- Function for testing jsonb_populate_record. Returns true if the input jsonb_populate_record would finish without an error for the given input JSON object; that is, it's valid input, false otherwise.
-- `SELECT jsonb_populate_record_valid(NULL::jsb_char2, '{"a": "aaa"}'); →`
CREATE FUNCTION jsonb_populate_record_valid( base anyelement, from_json json ) RETURNS boolean;

-- Expands the top-level JSON array of objects to a set of rows having the composite type of the base argument. Each element of the JSON array is processed as described above for json[b]_populate_record.
-- `SELECT * FROM json_populate_recordset(NULL::twoints, '[{"a":1,"b":2}, {"a":3,"b":4}]') →`
CREATE FUNCTION json_populate_recordset( base anyelement, from_json json ) RETURNS setof anyelement;

-- Expands the top-level JSON array of objects to a set of rows having the composite type of the base argument. Each element of the JSON array is processed as described above for json[b]_populate_record.
CREATE FUNCTION jsonb_populate_recordset( base anyelement, from_json jsonb ) RETURNS setof anyelement;

-- Expands the top-level JSON object to a row having the composite type defined by an AS clause. (As with all functions returning record, the calling query must explicitly define the structure of the record with an AS clause.) The output record is filled from fields of the JSON object, in the same way as described above for json[b]_populate_record. Since there is no input record value, unmatched columns are always filled with nulls.
-- `SELECT * FROM json_to_record('{"a":1,"b":[1,2,3],"c":[1,2,3],"e":"bar","r": {"a": 123, "b": "a b c"}}') AS x(a int, b text, c int[], d text, r myrowtype) →`
CREATE FUNCTION json_to_record( json ) RETURNS record;

-- Expands the top-level JSON object to a row having the composite type defined by an AS clause. (As with all functions returning record, the calling query must explicitly define the structure of the record with an AS clause.) The output record is filled from fields of the JSON object, in the same way as described above for json[b]_populate_record. Since there is no input record value, unmatched columns are always filled with nulls.
CREATE FUNCTION jsonb_to_record( jsonb ) RETURNS record;

-- Expands the top-level JSON array of objects to a set of rows having the composite type defined by an AS clause. (As with all functions returning record, the calling query must explicitly define the structure of the record with an AS clause.) Each element of the JSON array is processed as described above for json[b]_populate_record.
-- `SELECT * FROM json_to_recordset('[{"a":1,"b":"foo"}, {"a":"2","c":"bar"}]') AS x(a int, b text) →`
CREATE FUNCTION json_to_recordset( json ) RETURNS setof record;

-- Expands the top-level JSON array of objects to a set of rows having the composite type defined by an AS clause. (As with all functions returning record, the calling query must explicitly define the structure of the record with an AS clause.) Each element of the JSON array is processed as described above for json[b]_populate_record.
CREATE FUNCTION jsonb_to_recordset( jsonb ) RETURNS setof record;

-- Returns jsonb_in with the item designated by path replaced by replacement, or with replacement added if create_if_missing is true (which is the default) and the item designated by path does not exist. 
-- `jsonb_set('[{"f1":1,"f2":null},2,null,3]', '{0,f1}', '[2,3,4]', false) → [{"f1": [2, 3, 4], "f2": null}, 2, null, 3]`
CREATE FUNCTION jsonb_set( jsonb_in jsonb, path text[], replacement jsonb [, create_if_missing boolean ] ) RETURNS jsonb;

-- If replacement is not NULL, behaves identically to jsonb_set. Otherwise behaves according to the value of null_value_treatment which must be one of 'raise_exception', 'use_json_null', 'delete_key', or 'return_target'. The default is 'use_json_null'.
-- `jsonb_set_lax('[{"f1":1,"f2":null},2,null,3]', '{0,f1}', null) → [{"f1": null, "f2": null}, 2, null, 3]`
CREATE FUNCTION jsonb_set_lax( jsonb_in jsonb, path text[], replacement jsonb [, create_if_missing boolean [, null_value_treatment text ]] ) RETURNS jsonb;

-- Returns jsonb_in with replacement inserted. 
-- `jsonb_insert('{"a": [0,1,2]}', '{a, 1}', '"new_value"') → {"a": [0, "new_value", 1, 2]}`
CREATE FUNCTION jsonb_insert( jsonb_in jsonb, path text[], replacement jsonb [, insert_after boolean ] ) RETURNS jsonb;

-- Deletes all object fields that have null values from the given JSON value, recursively. If strip_in_arrays is true (the default is false), null array elements are also stripped. Otherwise they are not stripped. Bare null values are never stripped.
-- `json_strip_nulls('[{"f1":1, "f2":null}, 2, null, 3]') → [{"f1":1},2,null,3]`
CREATE FUNCTION json_strip_nulls( target json [,strip_in_arrays boolean ] ) RETURNS json;

-- Deletes all object fields that have null values from the given JSON value, recursively. If strip_in_arrays is true (the default is false), null array elements are also stripped. Otherwise they are not stripped. Bare null values are never stripped.
-- `jsonb_strip_nulls('[1,2,null,3,4]', true) → [1,2,3,4]`
CREATE FUNCTION jsonb_strip_nulls( target jsonb [,strip_in_arrays boolean ] ) RETURNS jsonb;

-- Checks whether the JSON path returns any item for the specified JSON value. (This is useful only with SQL-standard JSON path expressions, not predicate check expressions, since those always return a value.) If the vars argument is specified, it must be a JSON object, and its fields provide named values to be substituted into the jsonpath expression. If the silent argument is specified and is true, the function suppresses the same errors as the @? and @@ operators do.
-- `jsonb_path_exists('{"a":[1,2,3,4,5]}', '$.a[*] ? (@ >= $min && @ <= $max)', '{"min":2, "max":4}') → t`
CREATE FUNCTION jsonb_path_exists( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS boolean;

-- Returns the SQL boolean result of a JSON path predicate check for the specified JSON value. (This is useful only with predicate check expressions, not SQL-standard JSON path expressions, since it will either fail or return NULL if the path result is not a single boolean value.) The optional vars and silent arguments act the same as for jsonb_path_exists.
-- `jsonb_path_match('{"a":[1,2,3,4,5]}', 'exists($.a[*] ? (@ >= $min && @ <= $max))', '{"min":2, "max":4}') → t`
CREATE FUNCTION jsonb_path_match( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS boolean;

-- Returns all JSON items returned by the JSON path for the specified JSON value. For SQL-standard JSON path expressions it returns the JSON values selected from target. For predicate check expressions it returns the result of the predicate check: true, false, or null. The optional vars and silent arguments act the same as for jsonb_path_exists.
-- `SELECT * FROM jsonb_path_query('{"a":[1,2,3,4,5]}', '$.a[*] ? (@ >= $min && @ <= $max)', '{"min":2, "max":4}') →`
CREATE FUNCTION jsonb_path_query( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS setof jsonb;

-- Returns all JSON items returned by the JSON path for the specified JSON value, as a JSON array. The parameters are the same as for jsonb_path_query.
-- `jsonb_path_query_array('{"a":[1,2,3,4,5]}', '$.a[*] ? (@ >= $min && @ <= $max)', '{"min":2, "max":4}') → [2, 3, 4]`
CREATE FUNCTION jsonb_path_query_array( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS jsonb;

-- Returns the first JSON item returned by the JSON path for the specified JSON value, or NULL if there are no results. The parameters are the same as for jsonb_path_query.
-- `jsonb_path_query_first('{"a":[1,2,3,4,5]}', '$.a[*] ? (@ >= $min && @ <= $max)', '{"min":2, "max":4}') → 2`
CREATE FUNCTION jsonb_path_query_first( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS jsonb;

-- These functions act like their counterparts described above without the _tz suffix, except that these functions support comparisons of date/time values that require timezone-aware conversions. 
-- `jsonb_path_exists_tz('["2015-08-01 12:00:00-05"]', '$[*] ? (@.datetime() < "2015-08-02".datetime())') → t`
CREATE FUNCTION jsonb_path_exists_tz( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS boolean;

-- These functions act like their counterparts described above without the _tz suffix, except that these functions support comparisons of date/time values that require timezone-aware conversions. 
CREATE FUNCTION jsonb_path_match_tz( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS boolean;

-- These functions act like their counterparts described above without the _tz suffix, except that these functions support comparisons of date/time values that require timezone-aware conversions. 
CREATE FUNCTION jsonb_path_query_tz( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS setof jsonb;

-- These functions act like their counterparts described above without the _tz suffix, except that these functions support comparisons of date/time values that require timezone-aware conversions. 
CREATE FUNCTION jsonb_path_query_array_tz( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS jsonb;

-- These functions act like their counterparts described above without the _tz suffix, except that these functions support comparisons of date/time values that require timezone-aware conversions. 
CREATE FUNCTION jsonb_path_query_first_tz( target jsonb, path jsonpath [, vars jsonb [, silent boolean ]] ) RETURNS jsonb;

-- Converts the given JSON value to pretty-printed, indented text.
-- `jsonb_pretty('[{"f1":1,"f2":null}, 2]') →`
CREATE FUNCTION jsonb_pretty( jsonb ) RETURNS text;

-- Returns the type of the top-level JSON value as a text string. Possible types are object, array, string, number, boolean, and null. (The null result should not be confused with an SQL NULL; see the examples.)
-- `json_typeof('-123.4') → number`
CREATE FUNCTION json_typeof( json ) RETURNS text;

-- Returns the type of the top-level JSON value as a text string. Possible types are object, array, string, number, boolean, and null. (The null result should not be confused with an SQL NULL; see the examples.)
CREATE FUNCTION jsonb_typeof( jsonb ) RETURNS text;
