-doc """
Erlang/OTP xmerl module. Call its exports as `xmerl_xpath:Function(Args)`.
""".
-module(xmerl_xpath).

  -doc """
  Equivalent to string(String, Doc, [], Doc, []).
  Types: `String :: xPathString(), Doc :: nodeEntity(), Scalar :: #xmlObj{type :: term(), value :: term()}`.
  """.
  -spec string(String, Doc) -> [nodeEntity()] | Scalar.

  -doc """
  Equivalent to string(String, Doc, [], Doc, Options).
  Types: `String :: xPathString(), Doc :: nodeEntity(), Options :: option_list(), Scalar :: #xmlObj{type :: term(), value :: term()}`.
  """.
  -spec string(String, Doc, Options) -> [nodeEntity()] | Scalar.

  -doc """
  Extract nodes from a parsed XML tree.
  Types: `String :: xPathString(), Node :: nodeEntity(), Parents :: parentList(), Doc :: nodeEntity(), Options :: option_list(), Scalar :: #xmlObj{type :: term(), value :: term()}`.
  """.
  -spec string(String, Node, Parents, Doc, Options) -> [nodeEntity()] | Scalar.
