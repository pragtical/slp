-doc """
Erlang/OTP sasl module. Call its exports as `alarm_handler:Function(Args)`.
""".
-module(alarm_handler).

  -doc """
  Sends event clear_alarm to all event handlers.
  """.
  -spec clear_alarm(alarm_id()) -> term().

  -doc """
  Returns a list of all active alarms. This function can only be used when the simple handler is installed.
  """.
  -spec get_alarms() -> [alarm()].

  -doc """
  Sends event set_alarm to all event handlers.
  """.
  -spec set_alarm(alarm()) -> term().
