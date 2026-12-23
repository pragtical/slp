-doc """
Erlang/OTP sasl module. Call its exports as `release_handler:Function(Args)`.
""".
-module(release_handler).

  -doc """
  Equivalent to check_install_release(Vsn, []).
  Types: `Vsn :: string(), OtherVsn :: string(), Descr :: term(), Reason :: term()`.
  """.
  -spec check_install_release(Vsn) -> {ok, OtherVsn, Descr} | {error, Reason}.

  -doc """
  Checks if the specified version Vsn of the release can be installed.
  Types: `Vsn :: string(), OtherVsn :: string(), Opts :: [Opt], Opt :: purge, Descr :: term(), Reason :: term()`.
  """.
  -spec check_install_release(Vsn, Opts) -> {ok, OtherVsn, Descr} | {error, Reason}.

  -doc """
  Equivalent to create_RELEASES("", RelDir, RelFile, Appdirs).
  Types: `RelDir :: string(), RelFile :: string(), AppDirs :: [{App, Vsn, Dir}], App :: atom(), Vsn :: string(), Dir :: string(), Reason :: term()`.
  """.
  -spec create_RELEASES(RelDir, RelFile, AppDirs) -> ok | {error, Reason}.

  -doc """
  Creates an initial RELEASES file to be used by the release handler.
  Types: `Root :: string(), RelDir :: string(), RelFile :: string(), AppDirs :: [{App, Vsn, Dir}], App :: atom(), Vsn :: string(), Dir :: string(), Reason :: term()`.
  """.
  -spec create_RELEASES(Root, RelDir, RelFile, AppDirs) -> ok | {error, Reason}.

  -doc """
  Equivalent to downgrade_app/3.
  Types: `App :: atom(), Dir :: string(), Unpurged :: [Module], Module :: atom(), Reason :: term()`.
  """.
  -spec downgrade_app(App, Dir) -> {ok, Unpurged} | restart_emulator | {error, Reason}.

  -doc """
  Downgrades an application App from the current version to a previous version OldVsn located in Dir according to the .appup file.
  Types: `App :: atom(), Dir :: string(), OldVsn :: string(), Unpurged :: [Module], Module :: atom(), Reason :: term()`.
  """.
  -spec downgrade_app(App, OldVsn, Dir) -> {ok, Unpurged} | restart_emulator | {error, Reason}.

  -doc """
  Tries to find an application downgrade script for App from the current version to a previous version OldVsn located in Dir.
  Types: `App :: atom(), OldVsn :: string(), Dir :: string(), Script :: Instructions :: term()`.
  """.
  -spec downgrade_script(App, OldVsn, Dir) -> {ok, Script}.

  -doc """
  Evaluates an application upgrade or downgrade script Script, the result from calling upgrade_script/2 or downgrade_script/3, exactly in the same way as install_release/1,2 does.
  Types: `App :: atom(), ToVsn :: string(), ToDir :: string(), Unpurged :: [{Module, PurgeMethod}], Module :: atom(), PurgeMethod :: term(), Reason :: term()`.
  """.
  -spec eval_appup_script(App, ToVsn, ToDir, Script :: term()) -> {ok, Unpurged} | restart_emulator | {error, Reason}.

  -doc """
  Installs a release-dependent file in the release structure.
  Types: `Vsn :: string(), File :: string(), Reason :: term()`.
  """.
  -spec install_file(Vsn, File) -> ok | {error, Reason}.

  -doc """
  Equivalent to install_release(Vsn, []).
  Types: `Vsn :: string(), OtherVsn :: string(), Descr :: term(), Reason :: {already_installed, Vsn} | {change_appl_data, term()} | {missing_base_app, OtherVsn, App} | {could_not_create_hybrid_boot, term()} | term(), App :: atom()`.
  """.
  -spec install_release(Vsn) -> {ok, OtherVsn, Descr} | {error, Reason}.

  -doc """
  Installs the specified version Vsn of the release.
  Types: `Vsn :: string(), OtherVsn :: string(), Opt :: {error_action, Action} | {code_change_timeout, Timeout} | {suspend_timeout, Timeout} | {update_paths, Bool}, Action :: restart | reboot, Timeout :: default | infinity | pos_integer(), Bool :: boolean(), Descr :: term(), Reason :: {illegal_option, Opt} | {already_installed, Vsn} | {change_appl_data, term()} | {missing_base_app, OtherVsn, App} | {could_not_create_hybrid_boot, term()} | term(), App :: atom()`.
  """.
  -spec install_release(Vsn, [Opt]) -> {ok, OtherVsn, Descr} | {continue_after_restart, OtherVsn, Descr} | {error, Reason}.

  -doc """
  Makes the specified release version Vsn permanent.
  Types: `Vsn :: string(), Reason :: {bad_status, Status :: term()} | term()`.
  """.
  -spec make_permanent(Vsn) -> ok | {error, Reason}.

  -doc """
  Reboots the system by making the old release permanent, and calls init:reboot() directly.
  Types: `Vsn :: string(), Reason :: {bad_status, Status :: term()} | term()`.
  """.
  -spec reboot_old_release(Vsn) -> ok | {error, Reason}.

  -doc """
  Removes a release and its files from the system.
  Types: `Vsn :: string(), Reason :: {permanent, Vsn} | client_node | term()`.
  """.
  -spec remove_release(Vsn) -> ok | {error, Reason}.

  -doc """
  Makes it possible to handle removal of releases outside the release handler.
  Types: `Vsn :: string(), Reason :: {permanent, Vsn} | term()`.
  """.
  -spec set_removed(Vsn) -> ok | {error, Reason}.

  -doc """
  Makes it possible to handle unpacking of releases outside the release handler.
  Types: `RelFile :: string(), AppDirs :: [{App, Vsn, Dir}], App :: atom(), Vsn :: string(), Dir :: string(), Reason :: term()`.
  """.
  -spec set_unpacked(RelFile, AppDirs) -> {ok, Vsn} | {error, Reason}.

  -doc """
  Unpacks a release package Name.tar.gz located in the releases directory.
  Types: `Name :: string(), Vsn :: string(), Reason :: client_node | term()`.
  """.
  -spec unpack_release(Name) -> {ok, Vsn} | {error, Reason}.

  -doc """
  Upgrades an application App from the current version to a new version located in Dir according to the .appup file.
  Types: `App :: atom(), Dir :: string(), Unpurged :: [Module], Module :: atom(), Reason :: term()`.
  """.
  -spec upgrade_app(App, Dir) -> {ok, Unpurged} | restart_emulator | {error, Reason}.

  -doc """
  Tries to find an application upgrade script for App from the current version to a new version located in Dir.
  Types: `App :: atom(), Dir :: string(), NewVsn :: string(), Script :: Instructions :: term()`.
  """.
  -spec upgrade_script(App, Dir) -> {ok, NewVsn, Script}.

  -doc """
  Returns all releases known to the release handler.
  Types: `Name :: string(), Vsn :: string(), Apps :: [AppVsn :: string()], Status :: unpacked | current | permanent | old`.
  """.
  -spec which_releases() -> [{Name, Vsn, Apps, Status}].

  -doc """
  Returns all releases, known to the release handler, of a specific status.
  Types: `Name :: string(), Vsn :: string(), Apps :: [AppVsn :: string()], Status :: unpacked | current | permanent | old`.
  """.
  -spec which_releases(Status) -> [{Name, Vsn, Apps, Status}].
