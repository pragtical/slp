-doc """
Erlang/OTP kernel module. Call its exports as `auth:Function(Args)`.
""".
-module(auth).

  -doc """
  Use erlang:get_cookie() in ERTS instead.
  Types: `Cookie :: cookie()`.
  """.
  -spec cookie() -> Cookie.

  -doc """
  Use erlang:set_cookie(node(), Cookie) in ERTS instead.
  Types: `TheCookie :: Cookie | [Cookie], Cookie :: cookie()`.
  """.
  -spec cookie(TheCookie) -> true.

  -doc """
  Returns yes if communication with Node is authorized.
  Types: `Node :: node()`.
  """.
  -spec is_auth(Node) -> yes | no.

  -doc """
  Equivalent to node_cookie(Node, Cookie).
  """.
  -spec node_cookie(Cookies :: [node() | cookie(), ...]) -> yes | no.

  -doc """
  Sets the magic cookie of Node to Cookie and verifies the status of the authorization.
  Types: `Node :: node(), Cookie :: cookie()`.
  """.
  -spec node_cookie(Node, Cookie) -> yes | no.
