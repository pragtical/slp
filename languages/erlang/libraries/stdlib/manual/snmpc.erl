-doc """
Erlang/OTP snmp module. Call its exports as `snmpc:Function(Args)`.
""".
-module(snmpc).

  -doc """
  Equivalent to compile/2.
  Types: `AtomFileNames :: [atom()], FileName :: string(), BinFileName :: string(), Reason :: term()`.
  """.
  -spec compile(AtomFileNames | FileName) -> {ok, BinFileName} | {error, Reason}.

  -doc """
  Compiles the specified MIB file <FileName>.mib. The compiled file BinFileName is called <FileName>.bin.
  Types: `FileName :: string(), Options :: [Option], Option :: agent_capabilities | {db, volatile | persistent | mnesia} | {deprecated, boolean()} | description | {group_check, boolean()} | {i, [snmp:dir()]} | {il, [snmp:dir()]} | imports | {module, module()} | module_identity | module_compliance | no_defs | {outdir, snmp:dir()} | reference | relaxed_row_name_assign_check | {verbosity, snmp:verbosity()} | {warnings, boolean()} | {warnings_as_errors, boolean()}, BinFileName :: string(), Reason :: term()`.
  """.
  -spec compile(FileName, Options) -> {ok, BinFileName} | {error, Reason}.

  -doc """
  Checks for multiple usage of object identifiers and traps between MIBs.
  Types: `FileNames :: [MibName], MibName :: string(), Reason :: term()`.
  """.
  -spec is_consistent(FileNames) -> ok | {error, Reason}.

  -doc """
  Generates a .hrl file with definitions of Erlang constants for the objects in the MIB. The .hrl file is called <MibName>.hrl. The MIB must be compiled, and present in the current directory.
  Types: `MibName :: string(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec mib_to_hrl(MibName) -> Result.
