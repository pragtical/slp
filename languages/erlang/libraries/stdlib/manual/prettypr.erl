-doc """
Erlang/OTP syntax_tools module. Call its exports as `prettypr:Function(Args)`.
""".
-module(prettypr).

  -doc """
  Concatenates documents vertically.
  """.
  -spec above(document(), document()) -> #above{d1 :: document(), d2 :: document()}.

  -doc """
  Concatenates documents horizontally.
  """.
  -spec beside(document(), document()) -> #beside{d1 :: document(), d2 :: document()}.

  -doc """
  Selects a "best" layout for a document, creating a corresponding fixed-layout document.
  """.
  -spec best(document(), integer(), integer()) -> empty | document().

  -doc """
  Forces a line break at the end of the given document.
  """.
  -spec break(document()) -> #above{d1 :: document(), d2 :: document()}.

  -doc """
  Yields the empty document, which has neither height nor width.
  """.
  -spec empty() -> null.

  -doc """
  Equivalent to floating(D, 0, 0).
  """.
  -spec floating(document()) -> #float{d :: document(), h :: integer(), v :: integer()}.

  -doc """
  Creates a "floating" document.
  """.
  -spec floating(document(), integer(), integer()) -> #float{d :: document(), h :: integer(), v :: integer()}.

  -doc """
  Equivalent to follow(D1, D2, 0).
  """.
  -spec follow(document(), document()) -> #beside{d1 :: document(), d2 :: document()}.

  -doc """
  Separates two documents by either a single space, or a line break and indentation.
  """.
  -spec follow(document(), document(), integer()) -> #beside{d1 :: document(), d2 :: document()}.

  -doc """
  Equivalent to format(D, 80).
  """.
  -spec format(document()) -> string().

  -doc """
  Equivalent to format(D, PaperWidth, 65).
  """.
  -spec format(document(), integer()) -> string().

  -doc """
  Computes a layout for a document and returns the corresponding text.
  """.
  -spec format(document(), integer(), integer()) -> string().

  -doc """
  Indents a document a number of character positions to the right.
  """.
  -spec nest(integer(), document()) -> document().

  -doc """
  Similar to text/1, but the result is treated as having zero width.
  """.
  -spec null_text(string()) -> #text{s :: deep_string()}.

  -doc """
  Equivalent to par(Ds, 0).
  """.
  -spec par([document()]) -> #sep{ds :: [document()], i :: integer(), p :: boolean()}.

  -doc """
  Arranges documents in a paragraph-like layout.
  """.
  -spec par([document()], integer()) -> #sep{ds :: [document()], i :: integer(), p :: boolean()}.

  -doc """
  Arranges documents horizontally or vertically, separated by whitespace.
  """.
  -spec sep([document()]) -> #sep{ds :: [document()], i :: integer(), p :: boolean()}.

  -doc """
  Yields a document representing a fixed, unbreakable sequence of characters.
  """.
  -spec text(string()) -> #text{s :: deep_string()}.

  -doc """
  Equivalent to text_par(Text, 0).
  """.
  -spec text_par(string()) -> document().

  -doc """
  Yields a document representing paragraph-formatted plain text.
  """.
  -spec text_par(string(), integer()) -> document().
