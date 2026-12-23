-doc """
Erlang/OTP xmerl module. Call its exports as `xmerl_eventp:Function(Args)`.
""".
-module(xmerl_eventp).

  -doc """
  Parse file containing an XML document, SAX style.
  Types: `Fname :: string(), CallBackModule :: module(), UserState :: term(), Options :: option_list(), NewUserState :: term()`.
  """.
  -spec file_sax(Fname, CallBackModule, UserState, Options) -> NewUserState.

  -doc """
  Parse file containing an XML document as a stream, DOM style.
  Types: `Fname :: string(), Options :: option_list(), Reason :: term()`.
  """.
  -spec stream(Fname, Options) -> {xmlElement(), list()} | {error, Reason}.

  -doc """
  Parse file containing an XML document as a stream, SAX style.
  Types: `Fname :: string(), CallBackModule :: module(), UserState :: term(), Options :: option_list(), Rest :: string(), Reason :: term()`.
  """.
  -spec stream_sax(Fname, CallBackModule, UserState, Options) -> {xmerl_scan:document(), Rest} | {error, Reason}.

  -doc """
  Parse file containing an XML document, SAX style.
  Types: `String :: list(), CallBackModule :: module(), UserState :: term(), Options :: option_list(), Rest :: string(), Reason :: term()`.
  """.
  -spec string_sax(String, CallBackModule, UserState, Options) -> {xmerl_scan:document(), Rest} | {error, Reason}.
