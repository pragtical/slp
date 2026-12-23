-doc """
Read from or write to the current group leader or an explicit I/O device. Formatted output uses control sequences beginning with `~`.
""".
-module(io).

  -doc """
  Print values from the data list. For example, `io:format("~p~n", [Value])` prints a term followed by a newline.
  """.
  -spec format(Format, Data) -> ok.

  -doc """
  Write character data without interpreting formatting directives. Include a newline explicitly when needed.
  """.
  -spec put_chars(Chars) -> ok.

  -doc """
  Display a prompt and read through the next newline. Handle `eof` or an error tuple before using the line.
  """.
  -spec get_line(Prompt) -> string().
