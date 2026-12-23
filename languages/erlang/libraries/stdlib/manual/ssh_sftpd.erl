-doc """
Erlang/OTP ssh module. Call its exports as `ssh_sftpd:Function(Args)`.
""".
-module(ssh_sftpd).

  -doc """
  Is to be used together with ssh:daemon/[1,2,3]
  Types: `Options :: [{cwd, string()} | {file_handler, CbMod | {CbMod, FileState}} | {max_files, integer()} | {max_handles, integer()} | {max_path, integer()} | {root, string()} | {sftpd_vsn, integer()}], Spec :: {Name, {CbMod, Options}}, Name :: string(), CbMod :: atom(), FileState :: term()`.
  """.
  -spec subsystem_spec(Options) -> Spec.
