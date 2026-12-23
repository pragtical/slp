-doc """
Erlang/OTP stdlib module. Call its exports as `erl_features:Function(Args)`.
""".
-module(erl_features).

  -doc """
  Return a list of all known features. This list will include features that have been removed (status rejected) and features that are no longer configurable (status permanent).
  """.
  -spec all() -> [feature()].

  -doc """
  Return a list of all configurable features, that is, features with status experimental or approved. These are the features that can be enabled or disabled.
  """.
  -spec configurable() -> [feature()].

  -doc """
  Return a list of the features that are currently enabled. Note that the set of enabled is set during startup and can then not be changed.
  """.
  -spec enabled() -> [feature()].

  -doc """
  Return a map containing information about the given feature.
  Types: `Description :: string(), FeatureInfoMap :: #{description := Description, short := Description, type := type(), keywords := [atom()], status := status(), experimental => release(), approved => release(), permanent => release(), rejected => release()}`.
  """.
  -spec info(feature()) -> FeatureInfoMap | no_return().

  -doc """
  Return the list of features enabled when compiling the module. The module need not be loaded, but is found if it exists in the loadpath. If not all features used by the module are enabled in the runtime, loading the module is not allowed.
  """.
  -spec used(module() | file:filename()) -> [feature()].
