-doc """
Erlang/OTP stdlib module. Call its exports as `orddict:Function(Args)`.
""".
-module(orddict).

  -doc """
  Appends a new Value to the current list of values associated with Key.
  Types: `Orddict1 :: orddict(Key, Value), Orddict2 :: orddict(Key, Value)`.
  """.
  -spec append(Key, Value, Orddict1) -> Orddict2.

  -doc """
  Appends a list of values ValList to the current list of values associated with Key.
  Types: `ValList :: [Value], Orddict1 :: orddict(Key, Value), Orddict2 :: orddict(Key, Value)`.
  """.
  -spec append_list(Key, ValList, Orddict1) -> Orddict2.

  -doc """
  Removes the item with key Key from dictionary OrdDict1.
  Types: `Orddict1 :: orddict(Key, Value), Orddict2 :: orddict(Key, Value)`.
  """.
  -spec erase(Key, Orddict1) -> Orddict2.

  -doc """
  Returns the value associated with Key in dictionary Orddict.
  Types: `Orddict :: orddict(Key, Value)`.
  """.
  -spec fetch(Key, Orddict) -> Value.

  -doc """
  Returns a list of all keys in a dictionary.
  Types: `Orddict :: orddict(Key, Value :: term()), Keys :: [Key]`.
  """.
  -spec fetch_keys(Orddict) -> Keys.

  -doc """
  Filters keys and values in Orddict1 using predicate function Pred.
  Types: `Pred :: fun((Key, Value) -> boolean()), Orddict1 :: orddict(Key, Value), Orddict2 :: orddict(Key, Value)`.
  """.
  -spec filter(Pred, Orddict1) -> Orddict2.

  -doc """
  Searches for a key in a dictionary.
  Types: `Orddict :: orddict(Key, Value)`.
  """.
  -spec find(Key, Orddict) -> {ok, Value} | error.

  -doc """
  Calls Fun on successive keys and values of Orddict together with an extra argument Acc (short for accumulator).
  Types: `Fun :: fun((Key, Value, AccIn) -> AccOut), Orddict :: orddict(Key, Value), Acc0 :: Acc, Acc1 :: Acc, AccIn :: Acc, AccOut :: Acc`.
  """.
  -spec fold(Fun, Acc0, Orddict) -> Acc1.

  -doc """
  Converts the Key-Value list List to a dictionary.
  Types: `List :: [{Key, Value}], Orddict :: orddict(Key, Value)`.
  """.
  -spec from_list(List) -> Orddict.

  -doc """
  Returns true if Orddict has no elements; otherwise, returns false.
  Types: `Orddict :: orddict()`.
  """.
  -spec is_empty(Orddict) -> boolean().

  -doc """
  Returns true if Key is contained in dictionary Orddict; otherwise, returns false.
  Types: `Orddict :: orddict(Key, Value :: term())`.
  """.
  -spec is_key(Key, Orddict) -> boolean().

  -doc """
  Calls Fun on successive keys and values of Orddict1 to return a new value for each key.
  Types: `Fun :: fun((Key, Value1) -> Value2), Orddict1 :: orddict(Key, Value1), Orddict2 :: orddict(Key, Value2)`.
  """.
  -spec map(Fun, Orddict1) -> Orddict2.

  -doc """
  Merges two dictionaries, Orddict1 and Orddict2, to create a new dictionary.
  Types: `Fun :: fun((Key, Value1, Value2) -> Value), Orddict1 :: orddict(Key, Value1), Orddict2 :: orddict(Key, Value2), Orddict3 :: orddict(Key, Value)`.
  """.
  -spec merge(Fun, Orddict1, Orddict2) -> Orddict3.

  -doc """
  Creates a new dictionary.
  """.
  -spec new() -> orddict(none(), none()).

  -doc """
  Returns the number of elements in an Orddict.
  Types: `Orddict :: orddict()`.
  """.
  -spec size(Orddict) -> non_neg_integer().

  -doc """
  Stores a Key-Value pair in a dictionary.
  Types: `Orddict1 :: orddict(Key, Value), Orddict2 :: orddict(Key, Value)`.
  """.
  -spec store(Key, Value, Orddict1) -> Orddict2.

  -doc """
  This function returns a value from a dictionary and a new dictionary without this value.
  Types: `Orddict :: orddict(Key, Value), Orddict1 :: orddict(Key, Value), Key :: term(), Value :: term()`.
  """.
  -spec take(Key, Orddict) -> {Value, Orddict1} | error.

  -doc """
  Converts a dictionary to a list representation.
  Types: `Orddict :: orddict(Key, Value), List :: [{Key, Value}]`.
  """.
  -spec to_list(Orddict) -> List.

  -doc """
  Updates a value in a dictionary by calling Fun on the value to get a new value.
  Types: `Fun :: fun((Value1 :: Value) -> Value2 :: Value), Orddict1 :: orddict(Key, Value), Orddict2 :: orddict(Key, Value)`.
  """.
  -spec update(Key, Fun, Orddict1) -> Orddict2.

  -doc """
  Updates a value in a dictionary by calling Fun on the value to get a new value.
  Types: `Initial :: Value, Fun :: fun((Value1 :: Value) -> Value2 :: Value), Orddict1 :: orddict(Key, Value), Orddict2 :: orddict(Key, Value)`.
  """.
  -spec update(Key, Fun, Initial, Orddict1) -> Orddict2.

  -doc """
  Adds Increment to the value associated with Key and stores this value.
  Types: `Orddict1 :: orddict(Key, Value), Orddict2 :: orddict(Key, Value), Increment :: number()`.
  """.
  -spec update_counter(Key, Increment, Orddict1) -> Orddict2.
