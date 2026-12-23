-doc """
Erlang/OTP eldap module. Call its exports as `eldap:Function(Args)`.
""".
-module(eldap).

  -doc """
  Add an entry. The entry must not exist.
  Types: `Handle :: handle(), Dn :: string(), Attributes :: [attribute()], Refs :: {referral, referrals()}, Reason :: term()`.
  """.
  -spec add(Handle, Dn, Attributes) -> ok | {ok, Refs} | {error, Reason}.

  -doc """
  Creates a filter where all Filter must be true.
  Types: `ListOfFilters :: [filter()]`.
  """.
  -spec and(ListOfFilters) -> filter().

  -doc """
  Create a approximation match filter.
  Types: `Type :: string(), Value :: string()`.
  """.
  -spec approxMatch(Type, Value) -> filter().

  -doc """
  Search baseobject only.
  """.
  -spec baseObject() -> scope().

  -doc """
  Shutdown the connection after sending an unbindRequest to the server.
  Types: `Handle :: handle()`.
  """.
  -spec close(Handle) -> ok.

  -doc """
  Delete an entry.
  Types: `Handle :: handle(), Dn :: string(), Refs :: {referral, referrals()}, Reason :: term()`.
  """.
  -spec delete(Handle, Dn) -> ok | {ok, Refs} | {error, Reason}.

  -doc """
  Always dereference aliases.
  """.
  -spec derefAlways() -> dereference().

  -doc """
  Dereference aliases only in finding the base.
  """.
  -spec derefFindingBaseObj() -> dereference().

  -doc """
  Dereference aliases only when searching.
  """.
  -spec derefInSearching() -> dereference().

  -doc """
  Create a equality filter.
  Types: `Type :: string(), Value :: string()`.
  """.
  -spec equalityMatch(Type, Value) -> filter().

  -doc """
  Creates an extensible match filter. For example,
  Types: `MatchValue :: string(), OptionalAttrs :: [{matchingRule, string()} | {type, string()} | {dnAttributes, boolean()}]`.
  """.
  -spec extensibleMatch(MatchValue, OptionalAttrs) -> filter().

  -doc """
  Create a greater or equal filter.
  Types: `Type :: string(), Value :: string()`.
  """.
  -spec greaterOrEqual(Type, Value) -> filter().

  -doc """
  Currently available information reveals the socket and the transport protocol, TCP or TLS (SSL), used by the LDAP connection.
  Types: `Handle :: handle()`.
  """.
  -spec info(Handle) -> connection_info().

  -doc """
  Create a less or equal filter.
  Types: `Type :: string(), Value :: string()`.
  """.
  -spec lessOrEqual(Type, Value) -> filter().

  -doc """
  Create an add modification operation.
  Types: `Type :: string(), Values :: [string()]`.
  """.
  -spec mod_add(Type, Values) -> modify_op().

  -doc """
  Create a delete modification operation.
  Types: `Type :: string(), Values :: [string()]`.
  """.
  -spec mod_delete(Type, Values) -> modify_op().

  -doc """
  Create a replace modification operation.
  Types: `Type :: string(), Values :: [string()]`.
  """.
  -spec mod_replace(Type, Values) -> modify_op().

  -doc """
  Modify an entry.
  Types: `Handle :: handle(), Dn :: string(), ModifyOps :: [term()], Refs :: {referral, referrals()}, Reason :: term()`.
  """.
  -spec modify(Handle, Dn, ModifyOps) -> ok | {ok, Refs} | {error, Reason}.

  -doc """
  Modify the DN of an entry.
  Types: `Handle :: handle(), Dn :: string(), NewRDN :: string(), DeleteOldRDN :: boolean(), NewSupDN :: string(), Refs :: {referral, referrals()}, Reason :: term()`.
  """.
  -spec modify_dn(Handle, Dn, NewRDN, DeleteOldRDN, NewSupDN) -> ok | {ok, Refs} | {error, Reason}.

  -doc """
  Modify the password of a user. See modify_password/4.
  Types: `Handle :: handle(), Dn :: string(), NewPasswd :: string(), Refs :: {referral, referrals()}, GenPasswd :: string()`.
  """.
  -spec modify_password(Handle, Dn, NewPasswd) -> ok | {ok, Refs} | {error, term()} | {ok, GenPasswd}.

  -doc """
  Modify the password of a user.
  Types: `Handle :: handle(), Dn :: string(), NewPasswd :: string(), OldPasswd :: string(), Refs :: {referral, referrals()}, GenPasswd :: string()`.
  """.
  -spec modify_password(Handle, Dn, NewPasswd, OldPasswd) -> ok | {ok, Refs} | {error, term()} | {ok, GenPasswd}.

  -doc """
  Never dereference aliases, treat aliases as entries.
  """.
  -spec neverDerefAliases() -> dereference().

  -doc """
  Negate a filter.
  Types: `Filter :: filter()`.
  """.
  -spec not(Filter) -> filter().

  -doc """
  Setup a connection to an LDAP server, the HOST's are tried in order.
  Types: `Hosts :: [Host], Host :: inet:socket_address() | inet:hostname(), Handle :: handle(), Reason :: term()`.
  """.
  -spec open(Hosts) -> {ok, Handle} | {error, Reason}.

  -doc """
  Setup a connection to an LDAP server, the HOST's are tried in order.
  Types: `Hosts :: [Host], Host :: inet:socket_address() | inet:hostname(), Options :: [{port, integer()} | {log, function()} | {timeout, timeout()} | {ssl, boolean()} | {sslopts, [ssl:tls_client_option()]} | {tcpopts, [inet:inet_backend() | gen_tcp:connect_option()]}], Handle :: handle(), Reason :: term()`.
  """.
  -spec open(Hosts, Options) -> {ok, Handle} | {error, Reason}.

  -doc """
  Create a filter where at least one of the Filter must be true.
  Types: `ListOfFilters :: [filter()]`.
  """.
  -spec or(ListOfFilters) -> filter().

  -doc """
  Paged results is an extension to the LDAP protocol specified by RFC2696
  Types: `PageSize :: integer(), ControlOID :: string()`.
  """.
  -spec paged_result_control(PageSize) -> {control, ControlOID, true, binary()}.

  -doc """
  Paged results is an extension to the LDAP protocol specified by RFC2696
  Types: `PageSize :: integer(), Cookie :: string(), ControlOID :: string()`.
  """.
  -spec paged_result_control(PageSize, Cookie) -> {control, ControlOID, true, binary()}.

  -doc """
  Paged results is an extension to the LDAP protocol specified by RFC2696.
  """.
  -spec paged_result_cookie(#eldap_search_result{controls :: maybe_improper_list(), entries :: term(), referrals :: term()}) -> {error, no_cookie} | {ok, asn1_NOVALUE | [[any()] | byte() | {_, _} | {_, _, _}] | #'AttributeValueAssertion'{attributeDesc :: [any()], assertionValue :: [any()]}}.

  -doc """
  Create a filter which filters on attribute type presence.
  Types: `Type :: string()`.
  """.
  -spec present(Type) -> filter().

  -doc """
  Search the directory with the supplied the SearchOptions.
  Types: `Handle :: handle(), SearchOptions :: #eldap_search{base :: term(), filter :: term(), size_limit :: term(), scope :: term(), deref :: term(), attributes :: term(), types_only :: term(), timeout :: term()} | [search_option()], Refs :: {referral, referrals()}, Reason :: term()`.
  """.
  -spec search(Handle, SearchOptions) -> {ok, #eldap_search_result{entries :: term(), referrals :: term(), controls :: term()}} | {ok, Refs} | {error, Reason}.

  -doc """
  Authenticate the connection using simple authentication.
  Types: `Handle :: handle(), Dn :: string(), Password :: string(), Refs :: {referral, referrals()}, Reason :: term()`.
  """.
  -spec simple_bind(Handle, Dn, Password) -> ok | {ok, Refs} | {error, Reason}.

  -doc """
  Search the specified level only, i.e. do not recurse.
  """.
  -spec singleLevel() -> scope().

  -doc """
  Same as start_tls(Handle, Options, infinity)
  Types: `Handle :: handle(), TlsOptions :: [ssl:tls_client_option()], Refs :: {referral, referrals()}, Reason :: term()`.
  """.
  -spec start_tls(Handle, TlsOptions) -> ok | {ok, Refs} | {error, Reason}.

  -doc """
  Upgrade the connection associated with Handle to a TLS connection if possible.
  Types: `Handle :: handle(), TlsOptions :: [ssl:tls_client_option()], Timeout :: infinity | pos_integer(), Refs :: {referral, referrals()}, Reason :: term()`.
  """.
  -spec start_tls(Handle, TlsOptions, Timeout) -> ok | {ok, Refs} | {error, Reason}.

  -doc """
  Create a filter which filters on substrings.
  Types: `Type :: string(), SubStrings :: [{initial, string()} | {any, string()} | {final, string()}]`.
  """.
  -spec substrings(Type, SubStrings) -> filter().

  -doc """
  Search the entire subtree.
  """.
  -spec wholeSubtree() -> scope().
