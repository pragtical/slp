-- Converts an array of text strings to a tsvector. The given strings are used as lexemes as-is, without further processing. Array elements must not be empty strings or NULL.
-- `array_to_tsvector('{fat,cat,rat}'::text[]) → 'cat' 'fat' 'rat'`
CREATE FUNCTION array_to_tsvector( text[] ) RETURNS tsvector;

-- Returns the OID of the current default text search configuration (as set by default_text_search_config).
-- `get_current_ts_config() → english`
CREATE FUNCTION get_current_ts_config( ) RETURNS regconfig;

-- Returns the number of lexemes in the tsvector.
-- `length('fat:2,4 cat:3 rat:5A'::tsvector) → 3`
CREATE FUNCTION length( tsvector ) RETURNS integer;

-- Returns the number of lexemes plus operators in the tsquery.
-- `numnode('(fat & rat) | cat'::tsquery) → 5`
CREATE FUNCTION numnode( tsquery ) RETURNS integer;

-- Converts text to a tsquery, normalizing words according to the specified or default configuration. Any punctuation in the string is ignored (it does not determine query operators). The resulting query matches documents containing all non-stopwords in the text.
-- `plainto_tsquery('english', 'The Fat Rats') → 'fat' & 'rat'`
CREATE FUNCTION plainto_tsquery( [ config regconfig, ] query text ) RETURNS tsquery;

-- Converts text to a tsquery, normalizing words according to the specified or default configuration. Any punctuation in the string is ignored (it does not determine query operators). The resulting query matches phrases containing all non-stopwords in the text.
-- `phraseto_tsquery('english', 'The Fat Rats') → 'fat' <-> 'rat'`
CREATE FUNCTION phraseto_tsquery( [ config regconfig, ] query text ) RETURNS tsquery;

-- Converts text to a tsquery, normalizing words according to the specified or default configuration. Quoted word sequences are converted to phrase tests. The word “or” is understood as producing an OR operator, and a dash produces a NOT operator; other punctuation is ignored. This approximates the behavior of some common web search tools.
-- `websearch_to_tsquery('english', '"fat rat" or cat dog') → 'fat' <-> 'rat' | 'cat' & 'dog'`
CREATE FUNCTION websearch_to_tsquery( [ config regconfig, ] query text ) RETURNS tsquery;

-- Produces a representation of the indexable portion of a tsquery. A result that is empty or just T indicates a non-indexable query.
-- `querytree('foo & ! bar'::tsquery) → 'foo'`
CREATE FUNCTION querytree( tsquery ) RETURNS text;

-- Assigns the specified weight to each element of the vector.
-- `setweight('fat:2,4 cat:3 rat:5B'::tsvector, 'A') → 'cat':3A 'fat':2A,4A 'rat':5A`
CREATE FUNCTION setweight( vector tsvector, weight "char" ) RETURNS tsvector;

-- Assigns the specified weight to elements of the vector that are listed in lexemes. The strings in lexemes are taken as lexemes as-is, without further processing. Strings that do not match any lexeme in vector are ignored.
-- `setweight('fat:2,4 cat:3 rat:5,6B'::tsvector, 'A', '{cat,rat}') → 'cat':3A 'fat':2,4 'rat':5A,6A`
CREATE FUNCTION setweight( vector tsvector, weight "char", lexemes text[] ) RETURNS tsvector;

-- Removes positions and weights from the tsvector.
-- `strip('fat:2,4 cat:3 rat:5A'::tsvector) → 'cat' 'fat' 'rat'`
CREATE FUNCTION strip( tsvector ) RETURNS tsvector;

-- Converts text to a tsquery, normalizing words according to the specified or default configuration. The words must be combined by valid tsquery operators.
-- `to_tsquery('english', 'The & Fat & Rats') → 'fat' & 'rat'`
CREATE FUNCTION to_tsquery( [ config regconfig, ] query text ) RETURNS tsquery;

-- Converts text to a tsvector, normalizing words according to the specified or default configuration. Position information is included in the result.
-- `to_tsvector('english', 'The Fat Rats') → 'fat':2 'rat':3`
CREATE FUNCTION to_tsvector( [ config regconfig, ] document text ) RETURNS tsvector;

-- Converts each string value in the JSON document to a tsvector, normalizing words according to the specified or default configuration. The results are then concatenated in document order to produce the output. Position information is generated as though one stopword exists between each pair of string values. (Beware that “document order” of the fields of a JSON object is implementation-dependent when the input is jsonb; observe the difference in the examples.)
-- `to_tsvector('english', '{"aa": "The Fat Rats", "b": "dog"}'::json) → 'dog':5 'fat':2 'rat':3`
CREATE FUNCTION to_tsvector( [ config regconfig, ] document json ) RETURNS tsvector;

-- Converts each string value in the JSON document to a tsvector, normalizing words according to the specified or default configuration. The results are then concatenated in document order to produce the output. Position information is generated as though one stopword exists between each pair of string values. (Beware that “document order” of the fields of a JSON object is implementation-dependent when the input is jsonb; observe the difference in the examples.)
-- `to_tsvector('english', '{"aa": "The Fat Rats", "b": "dog"}'::json) → 'dog':5 'fat':2 'rat':3`
CREATE FUNCTION to_tsvector( [ config regconfig, ] document jsonb ) RETURNS tsvector;

-- Selects each item in the JSON document that is requested by the filter and converts each one to a tsvector, normalizing words according to the specified or default configuration. 
-- `json_to_tsvector('english', '{"a": "The Fat Rats", "b": 123}'::json, '["string", "numeric"]') → '123':5 'fat':2 'rat':3`
CREATE FUNCTION json_to_tsvector( [ config regconfig, ] document json, filter jsonb ) RETURNS tsvector;

-- Selects each item in the JSON document that is requested by the filter and converts each one to a tsvector, normalizing words according to the specified or default configuration. 
CREATE FUNCTION jsonb_to_tsvector( [ config regconfig, ] document jsonb, filter jsonb ) RETURNS tsvector;

-- Removes any occurrence of the given lexeme from the vector. The lexeme string is treated as a lexeme as-is, without further processing.
-- `ts_delete('fat:2,4 cat:3 rat:5A'::tsvector, 'fat') → 'cat':3 'rat':5A`
CREATE FUNCTION ts_delete( vector tsvector, lexeme text ) RETURNS tsvector;

-- Removes any occurrences of the lexemes in lexemes from the vector. The strings in lexemes are taken as lexemes as-is, without further processing. Strings that do not match any lexeme in vector are ignored.
-- `ts_delete('fat:2,4 cat:3 rat:5A'::tsvector, ARRAY['fat','rat']) → 'cat':3`
CREATE FUNCTION ts_delete( vector tsvector, lexemes text[] ) RETURNS tsvector;

-- Selects only elements with the given weights from the vector.
-- `ts_filter('fat:2,4 cat:3b,7c rat:5A'::tsvector, '{a,b}') → 'cat':3B 'rat':5A`
CREATE FUNCTION ts_filter( vector tsvector, weights "char"[] ) RETURNS tsvector;

-- Displays, in an abbreviated form, the match(es) for the query in the document, which must be raw text not a tsvector. Words in the document are normalized according to the specified or default configuration before matching to the query. Use of this function is discussed in Section 12.3.4, which also describes the available options.
-- `ts_headline('The fat cat ate the rat.', 'cat') → The fat <b>cat</b> ate the rat.`
CREATE FUNCTION ts_headline( [ config regconfig, ] document text, query tsquery [, options text ] ) RETURNS text;

-- Displays, in an abbreviated form, match(es) for the query that occur in string values within the JSON document. See Section 12.3.4 for more details.
-- `ts_headline('{"cat":"raining cats and dogs"}'::jsonb, 'cat') → {"cat": "raining <b>cats</b> and dogs"}`
CREATE FUNCTION ts_headline( [ config regconfig, ] document json, query tsquery [, options text ] ) RETURNS text;

-- Displays, in an abbreviated form, match(es) for the query that occur in string values within the JSON document. See Section 12.3.4 for more details.
-- `ts_headline('{"cat":"raining cats and dogs"}'::jsonb, 'cat') → {"cat": "raining <b>cats</b> and dogs"}`
CREATE FUNCTION ts_headline( [ config regconfig, ] document jsonb, query tsquery [, options text ] ) RETURNS text;

-- Computes a score showing how well the vector matches the query. See Section 12.3.3 for details.
-- `ts_rank(to_tsvector('raining cats and dogs'), 'cat') → 0.06079271`
CREATE FUNCTION ts_rank( [ weights real[], ] vector tsvector, query tsquery [, normalization integer ] ) RETURNS real;

-- Computes a score showing how well the vector matches the query, using a cover density algorithm. See Section 12.3.3 for details.
-- `ts_rank_cd(to_tsvector('raining cats and dogs'), 'cat') → 0.1`
CREATE FUNCTION ts_rank_cd( [ weights real[], ] vector tsvector, query tsquery [, normalization integer ] ) RETURNS real;

-- Replaces occurrences of target with substitute within the query. See Section 12.4.2.1 for details.
-- `ts_rewrite('a & b'::tsquery, 'a'::tsquery, 'foo|bar'::tsquery) → 'b' & ( 'foo' | 'bar' )`
CREATE FUNCTION ts_rewrite( query tsquery, target tsquery, substitute tsquery ) RETURNS tsquery;

-- Replaces portions of the query according to target(s) and substitute(s) obtained by executing a SELECT command. See Section 12.4.2.1 for details.
-- `SELECT ts_rewrite('a & b'::tsquery, 'SELECT t,s FROM aliases') → 'b' & ( 'foo' | 'bar' )`
CREATE FUNCTION ts_rewrite( query tsquery, select text ) RETURNS tsquery;

-- Constructs a phrase query that searches for matches of query1 and query2 at successive lexemes (same as <-> operator).
-- `tsquery_phrase(to_tsquery('fat'), to_tsquery('cat')) → 'fat' <-> 'cat'`
CREATE FUNCTION tsquery_phrase( query1 tsquery, query2 tsquery ) RETURNS tsquery;

-- Constructs a phrase query that searches for matches of query1 and query2 that occur exactly distance lexemes apart.
-- `tsquery_phrase(to_tsquery('fat'), to_tsquery('cat'), 10) → 'fat' <10> 'cat'`
CREATE FUNCTION tsquery_phrase( query1 tsquery, query2 tsquery, distance integer ) RETURNS tsquery;

-- Converts a tsvector to an array of lexemes.
-- `tsvector_to_array('fat:2,4 cat:3 rat:5A'::tsvector) → {cat,fat,rat}`
CREATE FUNCTION tsvector_to_array( tsvector ) RETURNS text[];

-- Expands a tsvector into a set of rows, one per lexeme.
-- `SELECT * FROM unnest('cat:3 fat:2,4 rat:5A'::tsvector) →`
CREATE FUNCTION unnest( tsvector ) RETURNS setof record ( lexeme text, positions smallint[], weights text );

-- Extracts and normalizes tokens from the document according to the specified or default text search configuration, and returns information about how each token was processed. See Section 12.8.1 for details.
-- `ts_debug('english', 'The Brightest supernovaes') → (asciiword,"Word, all ASCII",The,{english_stem},english_stem,{}) ...`
CREATE FUNCTION ts_debug( [ config regconfig, ] document text ) RETURNS setof record ( alias text, description text, token text, dictionaries regdictionary[], dictionary regdictionary, lexemes text[] );

-- Returns an array of replacement lexemes if the input token is known to the dictionary, or an empty array if the token is known to the dictionary but it is a stop word, or NULL if it is not a known word. See Section 12.8.3 for details.
-- `ts_lexize('english_stem', 'stars') → {star}`
CREATE FUNCTION ts_lexize( dict regdictionary, token text ) RETURNS text[];

-- Extracts tokens from the document txt using the named parser. See Section 12.8.2 for details.
-- `ts_parse('default', 'foo - bar') → (1,foo) ...`
CREATE FUNCTION ts_parse( parser_name text, txt text ) RETURNS setof record ( tokid integer, token text );

-- Extracts tokens from the document txt using a parser specified by OID. See Section 12.8.2 for details.
-- `ts_parse(3722, 'foo - bar') → (1,foo) ...`
CREATE FUNCTION ts_parse( parser_oid oid, txt text ) RETURNS setof record ( tokid integer, token text );

-- Returns a table that describes each type of token the named parser can recognize. See Section 12.8.2 for details.
-- `ts_token_type('default') → (1,asciiword,"Word, all ASCII") ...`
CREATE FUNCTION ts_token_type( parser_name text ) RETURNS setof record ( tokid integer, alias text, description text );

-- Returns a table that describes each type of token a parser specified by OID can recognize. See Section 12.8.2 for details.
-- `ts_token_type(3722) → (1,asciiword,"Word, all ASCII") ...`
CREATE FUNCTION ts_token_type( parser_oid oid ) RETURNS setof record ( tokid integer, alias text, description text );

-- Executes the query, which must return a single tsvector column, and returns statistics about each distinct lexeme contained in the data. See Section 12.4.4 for details.
-- `ts_stat('SELECT vector FROM apod') → (foo,10,15) ...`
CREATE FUNCTION ts_stat( query text [, weights text ] ) RETURNS setof record ( word text, ndoc integer, nentry integer );
