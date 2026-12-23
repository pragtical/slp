-doc """
Erlang/OTP stdlib module. Call its exports as `dict:Function(Args)`.
""".
-module(dict).

  -doc """
  Appends a new Value to the current list of values associated with Key.
  Types: `Dict1 :: dict(Key, Value), Dict2 :: dict(Key, Value)`.
  """.
  -spec append(Key, Value, Dict1) -> Dict2.

  -doc """
  Appends a list of values ValList to the current list of values associated with Key.
  Types: `Dict1 :: dict(Key, Value), Dict2 :: dict(Key, Value), ValList :: [Value]`.
  """.
  -spec append_list(Key, ValList, Dict1) -> Dict2.

  -doc """
  Erases an item with a given key from a dictionary.
  Types: `Dict1 :: dict(Key, Value), Dict2 :: dict(Key, Value)`.
  """.
  -spec erase(Key, Dict1) -> Dict2.

  -doc """
  Returns the value associated with Key in dictionary Dict.
  Types: `Dict :: dict(Key, Value)`.
  """.
  -spec fetch(Key, Dict) -> Value.

  -doc """
  Returns a list of all keys in dictionary Dict.
  Types: `Dict :: dict(Key, Value :: term()), Keys :: [Key]`.
  """.
  -spec fetch_keys(Dict) -> Keys.

  -doc """
  Returns a dictionary of all keys and values in Dict1 for which Pred(Key, Value) is true.
  Types: `Pred :: fun((Key, Value) -> boolean()), Dict1 :: dict(Key, Value), Dict2 :: dict(Key, Value)`.
  """.
  -spec filter(Pred, Dict1) -> Dict2.

  -doc """
  Searches for a key in dictionary Dict.
  Types: `Dict :: dict(Key, Value)`.
  """.
  -spec find(Key, Dict) -> {ok, Value} | error.

  -doc """
  Calls Fun on successive keys and values of dictionary Dict together with an extra argument Acc (short for accumulator).
  Types: `Fun :: fun((Key, Value, AccIn) -> AccOut), Dict :: dict(Key, Value), Acc0 :: Acc, Acc1 :: Acc, AccIn :: Acc, AccOut :: Acc`.
  """.
  -spec fold(Fun, Acc0, Dict) -> Acc1.

  -doc """
  Converts the Key-Value list List to a dictionary.
  Types: `Dict :: dict(Key, Value), List :: [{Key, Value}]`.
  """.
  -spec from_list(List) -> Dict.

  -doc """
  Returns true if dictionary Dict has no elements; otherwise, returns false.
  Types: `Dict :: dict()`.
  """.
  -spec is_empty(Dict) -> boolean().

  -doc """
  Tests whether Key is contained in dictionary Dict.
  Types: `Dict :: dict(Key, Value :: term())`.
  """.
  -spec is_key(Key, Dict) -> boolean().

  -doc """
  Calls Fun on successive keys and values of dictionary Dict1 to return a new value for each key.
  Types: `Fun :: fun((Key, Value1) -> Value2), Dict1 :: dict(Key, Value1), Dict2 :: dict(Key, Value2)`.
  """.
  -spec map(Fun, Dict1) -> Dict2.

  -doc """
  Merges two dictionaries, Dict1 and Dict2, to create a new dictionary.
  Types: `Fun :: fun((Key, Value1, Value2) -> Value), Dict1 :: dict(Key, Value1), Dict2 :: dict(Key, Value2), Dict3 :: dict(Key, Value)`.
  """.
  -spec merge(Fun, Dict1, Dict2) -> Dict3.

  -doc """
  Creates a new dictionary.
  """.
  -spec new() -> dict().

  -doc """
  Returns the number of elements in dictionary Dict.
  Types: `Dict :: dict()`.
  """.
  -spec size(Dict) -> non_neg_integer().

  -doc """
  Stores a Key-Value pair in a dictionary.
  Types: `Dict1 :: dict(Key, Value), Dict2 :: dict(Key, Value)`.
  """.
  -spec store(Key, Value, Dict1) -> Dict2.

  -doc """
  This function returns a value from a dictionary and a new dictionary without this value.
  Types: `Dict :: dict(Key, Value), Dict1 :: dict(Key, Value), Key :: term(), Value :: term()`.
  """.
  -spec take(Key, Dict) -> {Value, Dict1} | error.

  -doc """
  Converts a dictionary to a list representation.
  Types: `Dict :: dict(Key, Value), List :: [{Key, Value}]`.
  """.
  -spec to_list(Dict) -> List.

  -doc """
  Updates a value in a dictionary by calling Fun on the value to get a new value.
  Types: `Dict1 :: dict(Key, Value), Dict2 :: dict(Key, Value), Fun :: fun((Value1 :: Value) -> Value2 :: Value)`.
  """.
  -spec update(Key, Fun, Dict1) -> Dict2.

  -doc """
  Updates a value in a dictionary by calling Fun on the value to get a new value.
  Types: `Dict1 :: dict(Key, Value), Dict2 :: dict(Key, Value), Fun :: fun((Value1 :: Value) -> Value2 :: Value), Initial :: Value`.
  """.
  -spec update(Key, Fun, Initial, Dict1) -> Dict2.

  -doc """
  Adds Increment to the value associated with Key and stores this value.
  Types: `Dict1 :: dict(Key, Value), Dict2 :: dict(Key, Value), Increment :: number()`.
  """.
  -spec update_counter(Key, Increment, Dict1) -> Dict2.
