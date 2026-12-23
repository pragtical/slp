-doc """
Erlang/OTP et module. Call its exports as `et_viewer:Function(Args)`.
""".
-module(et_viewer).

  -doc """
  Start a new event viewer and a corresponding collector and load them with trace events from a trace file.
  """.
  -spec file(FileName :: file:filename()) -> {ok, pid()} | {error, term()}.

  -doc """
  Returns the identifier of the collector process.
  """.
  -spec get_collector_pid(ViewerPid :: pid()) -> pid().

  -doc """
  Simplified start of a sequence chart viewer with global tracing activated.
  """.
  -spec start() -> {ok, pid()} | {error, term()}.

  -doc """
  Start of a sequence chart viewer without linking to the parent process.
  Types: `GUIorOptions :: wx | default | Options, Options :: [option() | et_collector:option()]`.
  """.
  -spec start(GUIorOptions) -> {ok, Viewer :: pid()} | {error, term()}.

  -doc """
  Start a sequence chart viewer for trace events (messages/actions)
  Types: `GUIorOptions :: wx | default | Options, Options :: [option() | et_collector:option()]`.
  """.
  -spec start_link(GUIorOptions) -> {ok, Viewer :: pid()} | {error, term()}.

  -doc """
  Stops a viewer process.
  """.
  -spec stop(ViewerPid :: pid()) -> ok.
