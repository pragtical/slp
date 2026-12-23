-doc """
Erlang/OTP stdlib module. Call its exports as `argparse:Function(Args)`.
""".
-module(argparse).

  -doc """
  Generates human-readable text for parser error. Does not include help/usage information, and does not provide localisation.
  """.
  -spec format_error(Reason :: parser_error()) -> unicode:chardata().

  -doc """
  Equivalent to help/2.
  """.
  -spec help(command()) -> string().

  -doc """
  Generates help/usage information text for the command supplied, or any nested command when command option is specified. Arguments are displayed in the same order as specified in Command. Does not provide localisation. Expects progname to be set, otherwise defaults to return value of init:get_argument(progname).
  """.
  -spec help(command(), parser_options()) -> unicode:chardata().

  -doc """
  Equivalent to parse/3.
  """.
  -spec parse(args(), command()) -> parse_result().

  -doc """
  Parses command line arguments according to the command specification. Raises an exception if the command specification is not valid. Use erl_error:format_exception/3,4 to see a friendlier message. Invalid command line input does not raise an exception, but makes parse/2,3 to return a tuple {error, parser_error()}.
  """.
  -spec parse(args(), command(), Options :: parser_options()) -> parse_result().

  -doc """
  Parses command line arguments and calls the matching command handler. Prints human-readable error, help/usage information for the discovered command, and halts the emulator with code 1 if there is any error in the command specification or user-provided command line input.
  """.
  -spec run(args(), command(), parser_options()) -> term().
