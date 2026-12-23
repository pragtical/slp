-doc """
Erlang/OTP xmerl module. Call its exports as `xmerl_xsd:Function(Args)`.
""".
-module(xmerl_xsd).

  -doc """
  Read the schema processing state from a file.
  Types: `State :: global_state(), Reason :: term()`.
  """.
  -spec file2state(FileName :: string()) -> {ok, State} | {error, Reason}.

  -doc """
  Format error descriptions to human readable strings.
  Types: `Reasons :: [Reason :: term()] | (Reason :: term())`.
  """.
  -spec format_error(Reasons) -> io_lib:chars().

  -doc """
  Equivalent to process_schema(Schema, []).
  """.
  -spec process_schema(Schema :: string()) -> _.

  -doc """
  Read an XML schema and check that it is valid.
  Types: `State :: global_state(), Reasons :: [Reason :: term()] | (Reason :: term())`.
  """.
  -spec process_schema(Schema :: string(), Options :: option_list()) -> {ok, State} | {error, Reasons}.

  -doc """
  Equivalent to process_schemas(Schemas, []).
  """.
  -spec process_schemas(Schemas :: list()) -> _.

  -doc """
  Read XML schemas and check that they are valid.
  Types: `Schemas :: [{NameSpace, Schema}, ...], Options :: option_list(), NameSpace :: term(), Schema :: string(), State :: global_state(), Reasons :: [Reason :: term()] | (Reason :: term())`.
  """.
  -spec process_schemas(Schemas, Options) -> {ok, State} | {error, Reasons}.

  -doc """
  Equivalent to process_validate(Schema, Element, []).
  """.
  -spec process_validate(Schema :: string(), Element :: xmerl:element()) -> _.

  -doc """
  Validate a parsed well-formed XML element towards an XML schema.
  Types: `Schema :: string(), Element :: xmerl:element(), Options :: option_list(), Result :: {ValidElement, global_state()} | {error, Reasons}, ValidElement :: xmerl:element(), Reasons :: [Reason :: term()] | (Reason :: term())`.
  """.
  -spec process_validate(Schema, Element, Options) -> Result.

  -doc """
  Equivalent to state2file(State, SchemaName).
  Types: `Reason :: term()`.
  """.
  -spec state2file(State :: global_state()) -> ok | {error, Reason}.

  -doc """
  Save the schema processing state to a file.
  Types: `Reason :: term()`.
  """.
  -spec state2file(global_state(), FileName :: string()) -> ok | {error, Reason}.

  -doc """
  Equivalent to validate(Element, State, []).
  """.
  -spec validate(Element :: xmerl:element(), State :: global_state()) -> _.

  -doc """
  Validate a parsed well-formed XML element (Element).
  Types: `Element :: xmerl:xmlElement(), Options :: option_list(), Result :: {ValidElement, global_state()} | {error, Reasons}, ValidElement :: xmerl:xmlElement(), Reasons :: [ErrorReason] | ErrorReason, ErrorReason :: term()`.
  """.
  -spec validate(Element, global_state(), Options) -> Result.
