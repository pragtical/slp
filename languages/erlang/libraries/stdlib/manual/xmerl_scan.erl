-doc """
Erlang/OTP xmerl module. Call its exports as `xmerl_scan:Function(Args)`.
""".
-module(xmerl_scan).

  -doc """
  Accumulate and normalize whitespace.
  Types: `Text :: string(), How :: preserve | normalize, Acc :: string(), NewAcc :: string(), NewText :: string()`.
  """.
  -spec accumulate_whitespace(Text, global_state(), How, Acc) -> {NewAcc, NewText, global_state()}.

  -doc """
  Fetch the ContinuationState.
  Types: `ContinuationState :: term()`.
  """.
  -spec cont_state(global_state()) -> ContinuationState.

  -doc """
  Set the ContinuationState, to be used in a continuation function.
  """.
  -spec cont_state(ContState :: term(), global_state()) -> global_state().

  -doc """
  Fetch the EventState.
  Types: `EventState :: term()`.
  """.
  -spec event_state(global_state()) -> EventState.

  -doc """
  Set the EventState, to be used in an event function.
  """.
  -spec event_state(EventState :: term(), global_state()) -> global_state().

  -doc """
  Fetch the FetchState.
  Types: `FetchState :: term()`.
  """.
  -spec fetch_state(global_state()) -> FetchState.

  -doc """
  Set the FetchState, to be used in a fetch function.
  """.
  -spec fetch_state(FetchState :: term(), global_state()) -> global_state().

  -doc """
  Equivalent to file(Filename, []).
  Types: `Rest :: string(), Reason :: term()`.
  """.
  -spec file(Filename :: string()) -> {xmlElement(), Rest} | {error, Reason}.

  -doc """
  Parse a file containing an XML document
  Types: `Rest :: string(), Reason :: term()`.
  """.
  -spec file(Filename :: string(), option_list()) -> {dynamic(), Rest} | {error, Reason}.

  -doc """
  Fetch the HookState.
  Types: `HookState :: term()`.
  """.
  -spec hook_state(global_state()) -> HookState.

  -doc """
  Set the HookState, to be used in a hook function.
  """.
  -spec hook_state(HookState :: term(), global_state()) -> global_state().

  -doc """
  Fetch the RulesState.
  Types: `RulesState :: term()`.
  """.
  -spec rules_state(global_state()) -> RulesState.

  -doc """
  Set the RulesState, to be used in a rules function.
  """.
  -spec rules_state(RulesState :: term(), global_state()) -> global_state().

  -doc """
  Equivalent to string(Text, []).
  Types: `Rest :: string()`.
  """.
  -spec string(Text :: string()) -> {xmlElement(), Rest}.

  -doc """
  Parse a string containing an XML document
  Types: `Rest :: string()`.
  """.
  -spec string(Text :: string(), option_list()) -> {dynamic(), Rest}.

  -doc """
  Fetch the UserState.
  Types: `UserState :: term()`.
  """.
  -spec user_state(global_state()) -> UserState.

  -doc """
  Set the UserState, to be used in a user function.
  """.
  -spec user_state(UserState :: term(), G :: global_state()) -> global_state().
