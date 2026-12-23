-doc """
Erlang/OTP os_mon module. Call its exports as `os_sup:Function(Args)`.
""".
-module(os_sup).

  -doc """
  Equivalent to disable("/etc", "/etc/syslog.conf").
  Types: `Res :: string()`.
  """.
  -spec disable() -> ok | {error, Res}.

  -doc """
  Disables the os_sup service. Needed on Solaris only.
  Types: `Dir :: string(), Conf :: string(), Res :: string()`.
  """.
  -spec disable(Dir, Conf) -> ok | {error, Res}.

  -doc """
  Equivalent to enable("/etc", "/etc/syslog.conf").
  Types: `Res :: string()`.
  """.
  -spec enable() -> ok | {error, Res}.

  -doc """
  Enables the os_sup service. Needed on Solaris only.
  Types: `Dir :: string(), Conf :: string(), Res :: string()`.
  """.
  -spec enable(Dir, Conf) -> ok | {error, Res}.
