-doc """
Erlang/OTP tools module. Call its exports as `cprof:Function(Args)`.
""".
-module(cprof).

  -doc """
  Equivalent to analyse(1).
  """.
  -spec analyse() -> {AllCallCount :: non_neg_integer(), ModAnalysisList :: mod_analysis_list()}.

  -doc """
  Collect call counters for one or more modules.
  Types: `Limit :: non_neg_integer(); (Mod) -> ModAnalysis :: mod_analysis() when Mod :: module()`.
  """.
  -spec analyse(Limit) -> {AllCallCount :: non_neg_integer(), ModAnalysisList :: mod_analysis_list()}.

  -doc """
  Collects and analyses all call counters for module Module.
  Types: `Mod :: module(), Limit :: non_neg_integer()`.
  """.
  -spec analyse(Mod, Limit) -> ModAnalysis :: mod_analysis().

  -doc """
  Pause call count tracing for all functions in all modules and stop it for all functions in modules to be loaded.
  """.
  -spec pause() -> non_neg_integer().

  -doc """
  If FuncSpec is an atom, it is assumed to be a module name, and this call is equivalent to pause(FuncSpec, '_', '_').
  Types: `FuncSpec :: (Mod :: module()) | mfa() | {FS :: term()}`.
  """.
  -spec pause(FuncSpec) -> non_neg_integer().

  -doc """
  Equivalent to pause(Mod, Func, '_').
  Types: `Mod :: module(), Func :: atom()`.
  """.
  -spec pause(Mod, Func) -> non_neg_integer().

  -doc """
  Pause call counters for matching functions in matching modules.
  Types: `Mod :: module(), Func :: atom(), Arity :: arity()`.
  """.
  -spec pause(Mod, Func, Arity) -> non_neg_integer().

  -doc """
  Equivalent to restart('_', '_', '_').
  """.
  -spec restart() -> non_neg_integer().

  -doc """
  If FuncSpec is an atom, it is assumed to be a module name, and this call is equivalent to restart(FuncSpec, '_', '_').
  Types: `FuncSpec :: (Mod :: module()) | mfa() | {FS :: term()}`.
  """.
  -spec restart(FuncSpec) -> non_neg_integer().

  -doc """
  Equivalent to restart(Mod, Func, '_').
  Types: `Mod :: module(), Func :: atom()`.
  """.
  -spec restart(Mod, Func) -> non_neg_integer().

  -doc """
  Restart call counters for the matching functions in matching modules that are call-count traced.
  Types: `Mod :: module(), Func :: atom(), Arity :: arity()`.
  """.
  -spec restart(Mod, Func, Arity) -> non_neg_integer().

  -doc """
  Start call count tracing for all functions in all modules, and also for all functions in modules to be loaded.
  """.
  -spec start() -> non_neg_integer().

  -doc """
  If FuncSpec is an atom, it is assumed to be a module name, and this call is equivalent to start(FuncSpec, '_', '_').
  Types: `FuncSpec :: (Mod :: module()) | mfa() | {FS :: term()}`.
  """.
  -spec start(FuncSpec) -> non_neg_integer().

  -doc """
  Equivalent to start(Mod, Func, '_').
  Types: `Mod :: module(), Func :: atom()`.
  """.
  -spec start(Mod, Func) -> non_neg_integer().

  -doc """
  Start call count tracing for matching functions in matching modules.
  Types: `Mod :: module(), Func :: atom(), Arity :: arity()`.
  """.
  -spec start(Mod, Func, Arity) -> non_neg_integer().

  -doc """
  Stop call count tracing for all functions in all modules, and also for all functions in modules to be loaded.
  """.
  -spec stop() -> non_neg_integer().

  -doc """
  If FuncSpec is an atom, it is assumed to be a module name, and this call is equivalent to stop(FuncSpec, '_', '_').
  Types: `FuncSpec :: (Mod :: module()) | mfa() | {FS :: term()}`.
  """.
  -spec stop(FuncSpec) -> non_neg_integer().

  -doc """
  Equivalent to stop(Mod, Func, '_').
  Types: `Mod :: module(), Func :: atom()`.
  """.
  -spec stop(Mod, Func) -> non_neg_integer().

  -doc """
  Stop call count tracing for matching functions in matching modules.
  Types: `Mod :: module(), Func :: atom(), Arity :: arity()`.
  """.
  -spec stop(Mod, Func, Arity) -> non_neg_integer().
