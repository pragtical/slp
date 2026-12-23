-doc """
Erlang/OTP asn1 module. Call its exports as `asn1ct:Function(Args)`.
""".
-module(asn1ct).

  -doc """
  Equivalent to compile(Asn1Module, []).
  Types: `Asn1Module :: atom() | string(), Reason :: term()`.
  """.
  -spec compile(Asn1Module) -> ok | {error, Reason}.

  -doc """
  Compiles the ASN.1 module Asn1Module and generates an Erlang module Asn1Module.erl with encode and decode functions for all types defined in the ASN.1 module.
  Types: `Asn1Module :: atom() | string(), Options :: [Option | OldOption], Option :: ber | per | uper | jer | der | compact_bit_string | legacy_bit_string | legacy_erlang_types | noobj | {n2n, EnumTypeName :: term()} | {outdir, Dir :: term()} | {i, IncludeDir :: term()} | asn1config | undec_rest | no_ok_wrapper | {macro_name_prefix, Prefix} | {record_name_prefix, Prefix} | verbose | warnings_as_errors | deterministic, OldOption :: ber | per, Reason :: term(), Prefix :: string()`.
  """.
  -spec compile(Asn1Module, Options) -> ok | {error, Reason}.

  -doc """
  Tests encoding and decoding of all types in Module.
  Types: `Module :: module(), Reason :: term()`.
  """.
  -spec test(Module) -> ok | {error, Reason}.

  -doc """
  Tests encoding and decoding of Module.
  Types: `Module :: module(), Type :: atom(), Options :: [{i, IncludeDir :: term()}], Reason :: term()`.
  """.
  -spec test(Module, Type | Options) -> ok | {error, Reason}.

  -doc """
  Performs a test of encode and decode of types in Module.
  Types: `Module :: module(), Type :: atom(), Value :: term(), Options :: [{i, IncludeDir :: term()}], Reason :: term()`.
  """.
  -spec test(Module, Type, Value | Options) -> ok | {error, Reason}.

  -doc """
  Returns an Erlang term that is an example of a valid Erlang representation of a value of the ASN.1 type Type.
  Types: `Module :: module(), Type :: atom(), Value :: term(), Reason :: term()`.
  """.
  -spec value(Module, Type) -> {ok, Value} | {error, Reason}.
