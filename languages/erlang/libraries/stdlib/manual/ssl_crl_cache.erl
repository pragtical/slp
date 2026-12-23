-doc """
Erlang/OTP ssl module. Call its exports as `ssl_crl_cache:Function(Args)`.
""".
-module(ssl_crl_cache).

  -doc """
  Delete CRLs from the ssl applications local cache.
  Types: `Entries :: crl_src() | uri_string:uri_string(), Reason :: ssl:reason()`.
  """.
  -spec delete(Entries) -> ok | {error, Reason}.

  -doc """
  Equivalent to insert/2.
  Types: `CRLSrc :: crl_src(), Reason :: ssl:reason()`.
  """.
  -spec insert(CRLSrc) -> ok | {error, Reason}.

  -doc """
  Insert CRLs into the ssl applications local cache, with or without a distribution point reference URI
  Types: `DistPointURI :: uri_string:uri_string(), CRLSrc :: crl_src(), Reason :: ssl:reason()`.
  """.
  -spec insert(DistPointURI, CRLSrc) -> ok | {error, Reason}.
