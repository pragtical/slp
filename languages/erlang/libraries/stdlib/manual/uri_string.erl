-doc """
Erlang/OTP stdlib module. Call its exports as `uri_string:Function(Args)`.
""".
-module(uri_string).

  -doc """
  This is a utility function meant to be used in the shell for printing the allowed characters in each major URI component, and also in the most important characters sets.
  """.
  -spec allowed_characters() -> [{atom(), list()}].

  -doc """
  Composes a form-urlencoded QueryString based on a QueryList, a list of non-percent-encoded key-value pairs.
  Types: `QueryList :: [{unicode:chardata(), unicode:chardata() | true}], QueryString :: uri_string() | error()`.
  """.
  -spec compose_query(QueryList) -> QueryString.

  -doc """
  Same as compose_query/1 but with an additional Options parameter, that controls the encoding ("charset") used by the encoding algorithm.
  Types: `QueryList :: [{unicode:chardata(), unicode:chardata() | true}], Options :: [{encoding, atom()}], QueryString :: uri_string() | error()`.
  """.
  -spec compose_query(QueryList, Options) -> QueryString.

  -doc """
  Dissects an urlencoded QueryString and returns a QueryList, a list of non-percent-encoded key-value pairs.
  Types: `QueryString :: uri_string(), QueryList :: [{unicode:chardata(), unicode:chardata() | true}] | error()`.
  """.
  -spec dissect_query(QueryString) -> QueryList.

  -doc """
  Transforms an URI into a normalized form using Syntax-Based Normalization as defined by RFC 3986.
  Types: `URI :: uri_string() | uri_map(), NormalizedURI :: uri_string() | error()`.
  """.
  -spec normalize(URI) -> NormalizedURI.

  -doc """
  Same as normalize/1 but with an additional Options parameter, that controls whether the normalized URI shall be returned as an uri_map().
  Types: `URI :: uri_string() | uri_map(), Options :: [return_map], NormalizedURI :: uri_string() | uri_map() | error()`.
  """.
  -spec normalize(URI, Options) -> NormalizedURI.

  -doc """
  Parses an RFC 3986 compliant uri_string/0 into a uri_map/0, that holds the parsed components of the URI. If parsing fails, an error tuple is returned.
  Types: `URIString :: uri_string(), URIMap :: uri_map() | error()`.
  """.
  -spec parse(URIString) -> URIMap.

  -doc """
  Decodes all percent-encoded triplets in the input that can be both a uri_string/0 and a uri_map/0.
  Types: `URI :: uri_string() | uri_map(), Result :: uri_string() | uri_map() | {error, {invalid, {atom(), {term(), term()}}}} | error()`.
  """.
  -spec percent_decode(URI) -> Result.

  -doc """
  Replaces characters out of unreserved set with their percent encoded equivalents.
  Types: `Data :: unicode:chardata(), QuotedData :: unicode:chardata()`.
  """.
  -spec quote(Data) -> QuotedData.

  -doc """
  Same as quote/1, but Safe allows user to provide a list of characters to be protected from encoding.
  Types: `Data :: unicode:chardata(), Safe :: string(), QuotedData :: unicode:chardata()`.
  """.
  -spec quote(Data, Safe) -> QuotedData.

  -doc """
  Creates an RFC 3986 compliant URIString (percent-encoded), based on the components of URIMap. If the URIMap is invalid, an error tuple is returned.
  Types: `URIMap :: uri_map(), URIString :: uri_string() | error()`.
  """.
  -spec recompose(URIMap) -> URIString.

  -doc """
  Convert a RefURI reference that might be relative to a given base URI into the parsed components of the reference's target, which can then be recomposed to form the target URI.
  Types: `RefURI :: uri_string() | uri_map(), BaseURI :: uri_string() | uri_map(), TargetURI :: uri_string() | error()`.
  """.
  -spec resolve(RefURI, BaseURI) -> TargetURI.

  -doc """
  Same as resolve/2 but with an additional Options parameter, that controls whether the target URI shall be returned as an uri_map(). There is one supported option: return_map.
  Types: `RefURI :: uri_string() | uri_map(), BaseURI :: uri_string() | uri_map(), Options :: [return_map], TargetURI :: uri_string() | uri_map() | error()`.
  """.
  -spec resolve(RefURI, BaseURI, Options) -> TargetURI.

  -doc """
  Transcodes an RFC 3986 compliant URIString, where Options is a list of tagged tuples, specifying the inbound (in_encoding) and outbound (out_encoding) encodings.
  Types: `URIString :: uri_string(), Options :: [{in_encoding, unicode:encoding()} | {out_encoding, unicode:encoding()}], Result :: uri_string() | error()`.
  """.
  -spec transcode(URIString, Options) -> Result.

  -doc """
  Percent decode characters.
  Types: `QuotedData :: unicode:chardata(), Data :: unicode:chardata()`.
  """.
  -spec unquote(QuotedData) -> Data.
