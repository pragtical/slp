-doc """
Erlang/OTP kernel module. Call its exports as `logger_filters:Function(Args)`.
""".
-module(logger_filters).

  -doc """
  This filter provides a way of filtering log events based on a domain field in Metadata. This field is optional, and the purpose of using it is to group log events from, for example, a specific functional area. This allows filtering or other specialized treatment in a Logger handler.
  Types: `LogEvent :: logger:log_event(), Extra :: {Action, Compare, MatchDomain}, Action :: log | stop, Compare :: super | sub | equal | not_equal | undefined, MatchDomain :: [atom()]`.
  """.
  -spec domain(LogEvent, Extra) -> logger:filter_return().

  -doc """
  This filter provides a way of filtering log events based on the log level. It matches log events by comparing the log level with a specified MatchLevel
  Types: `LogEvent :: logger:log_event(), Extra :: {Action, Operator, MatchLevel}, Action :: log | stop, Operator :: neq | eq | lt | gt | lteq | gteq, MatchLevel :: logger:level()`.
  """.
  -spec level(LogEvent, Extra) -> logger:filter_return().

  -doc """
  This filter matches all progress reports from supervisor and application_controller.
  Types: `LogEvent :: logger:log_event(), Extra :: log | stop`.
  """.
  -spec progress(LogEvent, Extra) -> logger:filter_return().

  -doc """
  This filter matches all events originating from a process that has its group leader on a remote node.
  Types: `LogEvent :: logger:log_event(), Extra :: log | stop`.
  """.
  -spec remote_gl(LogEvent, Extra) -> logger:filter_return().
