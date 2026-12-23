-doc """
Erlang/OTP stdlib module. Call its exports as `shell_default:Function(Args)`.
""".
-module(shell_default).

  -doc """
  Print the help for all shell commands.
  """.
  -spec help() -> true.
