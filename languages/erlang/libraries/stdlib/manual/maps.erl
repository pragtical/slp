-doc """
Erlang/OTP stdlib module. Call its exports as `maps:Function(Args)`.
""".
-module(maps).

  -doc """
  Returns a map Map where each key-value pair from MapOrIter satisfies the predicate Pred(Key, Value).
  Types: `Pred :: fun((Key, Value) -> boolean()), MapOrIter :: #{Key => Value} | iterator(Key, Value), Map :: #{Key => Value}`.
  """.
  -spec filter(Pred, MapOrIter) -> Map.

  -doc """
  Calls Fun(Key, Value1) on each key-value pair of MapOrIter to update or remove associations from MapOrIter.
  Types: `Fun :: fun((Key, Value1) -> boolean() | {true, Value2}), MapOrIter :: #{Key => Value1} | iterator(Key, Value1), Map :: #{Key => Value1 | Value2}`.
  """.
  -spec filtermap(Fun, MapOrIter) -> Map.

  -doc """
  Returns a tuple {ok, Value}, where Value is the value associated with Key, or error if no value is associated with Key in Map.
  Types: `Map :: #{Key => Value, _ => _}`.
  """.
  -spec find(Key, Map) -> {ok, Value} | error.

  -doc """
  Calls Fun(Key, Value, AccIn) for every Key to value Value association in MapOrIter, starting with AccIn bound to Acc0.
  Types: `Fun :: fun((Key, Value, AccIn) -> AccOut), Init :: term(), Acc :: AccOut, AccIn :: Init | AccOut, MapOrIter :: #{Key => Value} | iterator(Key, Value)`.
  """.
  -spec fold(Fun, Init, MapOrIter) -> Acc.

  -doc """
  Calls Fun(Key, Value) for every Key to Value association in MapOrIter.
  Types: `Fun :: fun((Key, Value) -> term()), MapOrIter :: #{Key => Value} | iterator(Key, Value)`.
  """.
  -spec foreach(Fun, MapOrIter) -> ok.

  -doc """
  Takes a list of keys and a value and builds a map where all keys are associated with the same value.
  Types: `Keys :: list(), Value :: term(), Map :: map()`.
  """.
  -spec from_keys(Keys, Value) -> Map.

  -doc """
  Takes a list of key-value tuples and builds a map.
  Types: `List :: [{Key, Value}], Key :: term(), Value :: term(), Map :: map()`.
  """.
  -spec from_list(List) -> Map.

  -doc """
  Returns value Value associated with Key if Map contains Key.
  Types: `Key :: term(), Map :: map(), Value :: term()`.
  """.
  -spec get(Key, Map) -> Value.

  -doc """
  Returns the value associated with key Key in Map, or Default if Key is not present in the map.
  Types: `Map :: #{Key => Value, _ => _}`.
  """.
  -spec get(Key, Map, Default) -> Value | Default.

  -doc """
  Partitions the given List into a map of groups.
  Types: `KeyFun :: fun((Elem) -> Key), GroupsMap :: #{Key => Group}, Key :: term(), List :: [Elem], Group :: [Elem], Elem :: term()`.
  """.
  -spec groups_from_list(KeyFun, List) -> GroupsMap.

  -doc """
  Partitions the given List into a map of groups.
  Types: `KeyFun :: fun((Elem) -> Key), ValueFun :: fun((Elem) -> Value), GroupsMap :: #{Key := Group}, Key :: term(), Value :: term(), List :: [Elem], Group :: [Value], Elem :: term()`.
  """.
  -spec groups_from_list(KeyFun, ValueFun, List) -> GroupsMap.

  -doc """
  Computes the intersection of maps Map1 and Map2, producing a single map Map3.
  Types: `Map1 :: #{Key => term()}, Map2 :: #{term() => Value2}, Map3 :: #{Key => Value2}`.
  """.
  -spec intersect(Map1, Map2) -> Map3.

  -doc """
  Computes the intersection of maps Map1 and Map2, producing a single map Map3, where values having the same key are combined using the Combiner fun.
  Types: `Map1 :: #{Key => Value1}, Map2 :: #{term() => Value2}, Combiner :: fun((Key, Value1, Value2) -> CombineResult), Map3 :: #{Key => CombineResult}`.
  """.
  -spec intersect_with(Combiner, Map1, Map2) -> Map3.

  -doc """
  Returns true if map Map contains Key; otherwise, returns false.
  Types: `Key :: term(), Map :: map()`.
  """.
  -spec is_key(Key, Map) -> boolean().

  -doc """
  Returns a map iterator Iterator that can be used by maps:next/1 to traverse the key-value associations in a map.
  Types: `Map :: #{Key => Value}, Iterator :: iterator(Key, Value)`.
  """.
  -spec iterator(Map) -> Iterator.

  -doc """
  Returns a map iterator Iterator that can be used by maps:next/1 to traverse the key-value associations in a map sorted by key using the given Order.
  Types: `Map :: #{Key => Value}, Order :: iterator_order(Key), Iterator :: iterator(Key, Value)`.
  """.
  -spec iterator(Map, Order) -> Iterator.

  -doc """
  Returns a complete list of keys contained in Map, in any order.
  Types: `Map :: #{Key => _}, Keys :: [Key]`.
  """.
  -spec keys(Map) -> Keys.

  -doc """
  Produces a new map Map by calling function Fun(Key, Value1) for every Key to value Value1 association in MapOrIter.
  Types: `Fun :: fun((Key, Value1) -> Value2), MapOrIter :: #{Key => Value1} | iterator(Key, Value1), Map :: #{Key => Value2}`.
  """.
  -spec map(Fun, MapOrIter) -> Map.

  -doc """
  Merges maps Map1 and Map2 into a single map Map3, where values from Map2 override those from Map1 for duplicate keys.
  Types: `Map1 :: map(), Map2 :: map(), Map3 :: map()`.
  """.
  -spec merge(Map1, Map2) -> Map3.

  -doc """
  Merges maps Map1 and Map2 into a single map Map3, combining values for duplicate keys using the Combiner fun.
  Types: `Map1 :: #{Key1 => Value1}, Map2 :: #{Key2 => Value2}, Combiner :: fun((Key1, Value1, Value2) -> CombineResult), Map3 :: #{Key1 => CombineResult, Key1 => Value1, Key2 => Value2}`.
  """.
  -spec merge_with(Combiner, Map1, Map2) -> Map3.

  -doc """
  Returns a new empty map.
  Types: `Map :: #{}`.
  """.
  -spec new() -> Map.

  -doc """
  Returns the next key-value association in Iterator and a new iterator for the remaining associations in the iterator.
  Types: `Iterator :: iterator(Key, Value), NextIterator :: iterator(Key, Value)`.
  """.
  -spec next(Iterator) -> {Key, Value, NextIterator} | none.

  -doc """
  Associates Key with Value in Map1, replacing any existing value, and returns a new map Map2 with the updated association alongside the original entries from Map1.
  Types: `Key :: term(), Value :: term(), Map1 :: map(), Map2 :: map()`.
  """.
  -spec put(Key, Value, Map1) -> Map2.

  -doc """
  Removes Key and its associated value from Map1, if it exists, and returns a new map Map2 without Key.
  Types: `Key :: term(), Map1 :: map(), Map2 :: map()`.
  """.
  -spec remove(Key, Map1) -> Map2.

  -doc """
  Returns the number of key-value associations in Map.
  Types: `Map :: map()`.
  """.
  -spec size(Map) -> non_neg_integer().

  -doc """
  Removes Key and its associated value from Map1, if it exists, returning a tuple with the removed value Value and the new map Map2; otherwise, returns error.
  Types: `Map1 :: #{Key => Value, _ => _}, Map2 :: #{_ => _}`.
  """.
  -spec take(Key, Map1) -> {Value, Map2} | error.

  -doc """
  Returns a list of pairs representing the key-value associations of MapOrIterator.
  Types: `MapOrIterator :: #{Key => Value} | iterator(Key, Value)`.
  """.
  -spec to_list(MapOrIterator) -> [{Key, Value}].

  -doc """
  If Key exists in Map1, its value is replaced with Value, and the function returns a new map Map2 with the updated association.
  Types: `Map1 :: #{Key := _, _ => _}, Map2 :: #{Key := Value, _ => _}`.
  """.
  -spec update(Key, Value, Map1) -> Map2.

  -doc """
  Updates a value in a Map1 associated with Key by calling Fun on the old value to produce a new value.
  Types: `Map1 :: #{Key := Value1, _ => _}, Map2 :: #{Key := Value2, _ => _}, Fun :: fun((Value1) -> Value2)`.
  """.
  -spec update_with(Key, Fun, Map1) -> Map2.

  -doc """
  Updates the value in Map1 for Key by applying Fun to the old value or using Init if Key is not present in the map.
  Types: `Map1 :: #{Key => Value1, _ => _}, Map2 :: #{Key := Value2 | Init, _ => _}, Fun :: fun((Value1) -> Value2)`.
  """.
  -spec update_with(Key, Fun, Init, Map1) -> Map2.

  -doc """
  Returns a complete list of values contained in map Map, in any order.
  Types: `Map :: #{_ => Value}, Values :: [Value]`.
  """.
  -spec values(Map) -> Values.

  -doc """
  Returns a new map Map2 with the keys K1 through Kn and their associated values from map Map1.
  Types: `Ks :: [K], Map1 :: #{K => V, _ => _}, Map2 :: #{K => V}`.
  """.
  -spec with(Ks, Map1) -> Map2.

  -doc """
  Returns a new map Map2 without keys K1 through Kn and their associated values from map Map1.
  Types: `Ks :: [K], Map1 :: map(), Map2 :: map(), K :: term()`.
  """.
  -spec without(Ks, Map1) -> Map2.
