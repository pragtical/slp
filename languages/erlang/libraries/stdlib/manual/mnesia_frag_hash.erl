-doc """
Erlang/OTP mnesia module. Call its exports as `mnesia_frag_hash:Function(Args)`.
""".
-module(mnesia_frag_hash).

  -doc """
  To scale well, it is a good idea to ensure that the records are evenly distributed over all fragments, including the new one.
  Types: `NewState :: term(), IterFrags :: [integer()], AdditionalLockFrags :: [integer()]`.
  """.
  -spec add_frag(State :: term()) -> {NewState, IterFrags, AdditionalLockFrags}.

  -doc """
  NewState is stored as hash_state among the other frag_properties.
  Types: `NewState :: term(), IterFrags :: [integer()], AdditionalLockFrags :: [integer()]`.
  """.
  -spec del_frag(State :: term()) -> {NewState, IterFrags, AdditionalLockFrags}.

  -doc """
  Starts when a fragmented table is created with the function mnesia:create_table/2 or when a normal (unfragmented) table is converted to be a fragmented table with mnesia:change_table_frag/2.
  Types: `Tab :: atom(), State :: term(), NewState :: term()`.
  """.
  -spec init_state(Tab, State) -> NewState.

  -doc """
  Starts whenever Mnesia needs to determine which fragment a certain record belongs to. It is typically started at read, write, and delete.
  Types: `State :: term(), Key :: term(), Fragnum :: integer()`.
  """.
  -spec key_to_frag_number(State, Key) -> Fragnum.

  -doc """
  This function is called whenever Mnesia needs to determine which fragments that need to be searched for a MatchSpec. It is typically called by select and match_object.
  Types: `State :: term(), MatchSpec :: ets:match_spec(), Fragnums :: [integer()]`.
  """.
  -spec match_spec_to_frag_numbers(State, MatchSpec) -> Fragnums.
