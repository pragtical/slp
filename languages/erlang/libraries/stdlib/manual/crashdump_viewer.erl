-doc """
Erlang/OTP observer module. Call its exports as `crashdump_viewer:Function(Args)`.
""".
-module(crashdump_viewer).

  -doc """
  Starts the Crashdump Viewer GUI and opens a file dialog where the crashdump can be selected.
  """.
  -spec start() -> ok | {error, term()}.

  -doc """
  Starts the Crashdump Viewer GUI and loads the specified crashdump.
  """.
  -spec start(File :: string()) -> ok | {error, term()}.

  -doc """
  Terminates the Crashdump Viewer and closes all GUI windows.
  """.
  -spec stop() -> ok.
