-doc """
Erlang/OTP xmerl module. Call its exports as `xmerl_xs:Function(Args)`.
""".
-module(xmerl_xs).

  -doc """
  The default fallback behaviour.
  Types: `Fun :: fun((xmerl:element()) -> io_lib:chars())`.
  """.
  -spec built_in_rules(Fun, E :: xmerl:element()) -> io_lib:chars().

  -doc """
  Extract the nodes from the xml tree according to XPath.
  Types: `String :: term(), E :: xmerl:element(), Result :: [xmerl:xmlElement() | xmerl:xmlAttribute() | xmerl:xmlText() | xmerl:xmlPI() | xmerl:xmlComment() | xmerl:xmlNsNode() | xmerl:xmlDocument()] | Scalar, Scalar :: #xmlObj{type :: term(), value :: term()}`.
  """.
  -spec select(String, E) -> Result.

  -doc """
  Concatenate all text nodes within the tree.
  Types: `E :: xmerl:element() | [xmerl:element()]`.
  """.
  -spec value_of(E) -> io_lib:chars().

  -doc """
  Lookalike to xsl:apply-templates.
  Types: `Fun :: fun((xmerl:element()) -> io_lib:chars()), ElementList :: [xmerl:element()] | xmerl:element()`.
  """.
  -spec xslapply(Fun, ElementList) -> io_lib:chars().
