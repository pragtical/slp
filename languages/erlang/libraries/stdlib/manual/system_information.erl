-doc """
Erlang/OTP runtime_tools module. Call its exports as `system_information:Function(Args)`.
""".
-module(system_information).

  -doc """
  Performs a sanity check on the system.
  Types: `Application :: atom(), ApplicationVersion :: string(), MissingRuntimeDependencies :: {missing_runtime_dependencies, ApplicationVersion, [ApplicationVersion]}, InvalidApplicationVersion :: {invalid_application_version, ApplicationVersion}, InvalidAppFile :: {invalid_app_file, Application}, Failure :: MissingRuntimeDependencies | InvalidApplicationVersion | InvalidAppFile, Failures :: [Failure]`.
  """.
  -spec sanity_check() -> ok | {failed, Failures}.

  -doc """
  Writes miscellaneous system information to file. This information will typically be requested by the Erlang/OTP team at Ericsson AB when reporting an issue.
  Types: `FileName :: file:name_all(), Reason :: file:posix() | badarg | terminated | system_limit`.
  """.
  -spec to_file(FileName) -> ok | {error, Reason}.
