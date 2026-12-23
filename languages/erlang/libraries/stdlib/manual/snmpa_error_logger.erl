-doc """
Erlang/OTP snmp module. Call its exports as `snmpa_error_logger:Function(Args)`.
""".
-module(snmpa_error_logger).

  -doc """
  The function is called if an error occurs during the configuration phase, for example if a syntax error is found in a configuration file.
  Types: `Format :: string(), Args :: list()`.
  """.
  -spec config_err(Format, Args) -> snmp:void().

  -doc """
  The function is called if a user related error occurs at run-time, for example if a user defined instrumentation function returns erroneous.
  Types: `Format :: string(), Args :: list()`.
  """.
  -spec user_err(Format, Args) -> snmp:void().
