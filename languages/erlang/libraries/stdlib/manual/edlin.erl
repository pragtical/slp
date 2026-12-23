-doc """
Erlang/OTP stdlib module. Call its exports as `edlin:Function(Args)`.
""".
-module(edlin).

  -doc """
  Get the current keymap used in the shell. Each key in the parent map represents a shell mode e.g. normal or search. Each map associated with the shell modes contains key sequences represented as strings, paired with an action, which is one of the valid actions mentioned above.
  """.
  -spec keymap() -> keymap().
