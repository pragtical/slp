-doc """
Erlang/OTP erts module. Call its exports as `persistent_term:Function(Args)`.
""".
-module(persistent_term).

  -doc """
  Erase the name for the persistent term with key Key.
  Types: `Key :: key(), Result :: boolean()`.
  """.
  -spec erase(Key) -> Result.

  -doc """
  Retrieve the keys and values for all persistent terms.
  Types: `List :: [{key(), value()}]`.
  """.
  -spec get() -> List.

  -doc """
  Retrieve the value for the persistent term associated with the key Key.
  Types: `Key :: key(), Value :: value()`.
  """.
  -spec get(Key) -> Value.

  -doc """
  Retrieve the value for the persistent term associated with the key Key.
  Types: `Key :: key(), Default :: value(), Value :: value()`.
  """.
  -spec get(Key, Default) -> Value.

  -doc """
  Return information about persistent terms in a map.
  Types: `Info :: #{count := Count, memory := Memory}, Count :: non_neg_integer(), Memory :: non_neg_integer()`.
  """.
  -spec info() -> Info.

  -doc """
  Store the value Value as a persistent term and associate it with the key Key.
  Types: `Key :: key(), Value :: value()`.
  """.
  -spec put(Key, Value) -> ok.

  -doc """
  Store the value Value as a persistent term and associate it with the key Key if the key Key doesn't already exist.
  Types: `Key :: key(), Value :: value()`.
  """.
  -spec put_new(Key, Value) -> ok.
