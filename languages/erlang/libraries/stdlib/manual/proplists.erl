-doc """
Erlang/OTP stdlib module. Call its exports as `proplists:Function(Args)`.
""".
-module(proplists).

  -doc """
  Similar to get_all_values/2, but each value is wrapped in a list unless it is already itself a list. The resulting list of lists is concatenated. This is often useful for "incremental" options.
  Types: `Key :: term(), ListIn :: [term()], ListOut :: [term()]`.
  """.
  -spec append_values(Key, ListIn) -> ListOut.

  -doc """
  Minimizes the representation of all entries in the list. This is equivalent to [property(P) || P <- ListIn].
  Types: `ListIn :: [property()], ListOut :: [property()]`.
  """.
  -spec compact(ListIn) -> ListOut.

  -doc """
  Deletes all entries associated with Key from List.
  Types: `Key :: term(), List :: [term()]`.
  """.
  -spec delete(Key, List) -> List.

  -doc """
  Expands particular properties to corresponding sets of properties (or other terms).
  Types: `Expansions :: [{Property :: property(), Expansion :: [term()]}], ListIn :: [term()], ListOut :: [term()]`.
  """.
  -spec expand(Expansions, ListIn) -> ListOut.

  -doc """
  Converts the map Map to a property list.
  Types: `Map :: #{Key => Value}, List :: [{Key, Value}], Key :: term(), Value :: term()`.
  """.
  -spec from_map(Map) -> List.

  -doc """
  Similar to get_value/2, but returns the list of values for all entries {Key, Value} in List. If no such entry exists, the result is the empty list.
  Types: `Key :: term(), List :: [term()]`.
  """.
  -spec get_all_values(Key, List) -> [term()].

  -doc """
  Returns the value of a boolean key/value option. If lookup(Key, List) would yield {Key, true}, this function returns true, otherwise false.
  Types: `Key :: term(), List :: [term()]`.
  """.
  -spec get_bool(Key, List) -> boolean().

  -doc """
  Returns an unordered list of the keys used in List, not containing duplicates.
  Types: `List :: [term()]`.
  """.
  -spec get_keys(List) -> [term()].

  -doc """
  Equivalent to get_value(Key, List, undefined).
  Types: `Key :: term(), List :: [term()]`.
  """.
  -spec get_value(Key, List) -> term().

  -doc """
  Returns the value of a simple key/value property in List. If lookup(Key, List) would yield {Key, Value}, this function returns the corresponding Value, otherwise Default.
  Types: `Key :: term(), List :: [term()], Default :: term()`.
  """.
  -spec get_value(Key, List, Default) -> term().

  -doc """
  Returns true if List contains at least one entry associated with Key, otherwise false.
  Types: `Key :: term(), List :: [term()]`.
  """.
  -spec is_defined(Key, List) -> boolean().

  -doc """
  Returns the first entry associated with Key in List, if one exists, otherwise returns none. For an atom A in the list, the tuple {A, true} is the entry associated with A.
  Types: `Key :: term(), List :: [term()]`.
  """.
  -spec lookup(Key, List) -> none | tuple().

  -doc """
  Returns the list of all entries associated with Key in List. If no such entry exists, the result is the empty list.
  Types: `Key :: term(), List :: [term()]`.
  """.
  -spec lookup_all(Key, List) -> [tuple()].

  -doc """
  Passes ListIn through a sequence of substitution/expansion stages. For an aliases operation, function substitute_aliases/2 is applied using the specified list of aliases:
  Types: `ListIn :: [term()], Stages :: [Operation], Operation :: {aliases, Aliases} | {negations, Negations} | {expand, Expansions}, Aliases :: [{Key, Key}], Negations :: [{Key, Key}], Expansions :: [{Property :: property(), Expansion :: [term()]}], ListOut :: [term()]`.
  """.
  -spec normalize(ListIn, Stages) -> ListOut.

  -doc """
  Creates a normal form (minimal) representation of a property. If PropertyIn is {Key, true}, where Key is an atom, Key is returned, otherwise the whole term PropertyIn is returned.
  Types: `PropertyIn :: property(), PropertyOut :: property()`.
  """.
  -spec property(PropertyIn) -> PropertyOut.

  -doc """
  Creates a normal form (minimal) representation of a simple key/value property. Returns Key if Value is true and Key is an atom, otherwise a tuple {Key, Value} is returned.
  Types: `Key :: term(), Value :: term(), Property :: atom() | {term(), term()}`.
  """.
  -spec property(Key, Value) -> Property.

  -doc """
  Partitions List into a list of sublists and a remainder.
  Types: `List :: [term()], Keys :: [term()], Lists :: [[term()]], Rest :: [term()]`.
  """.
  -spec split(List, Keys) -> {Lists, Rest}.

  -doc """
  Substitutes keys of properties. For each entry in ListIn, if it is associated with some key K1 such that {K1, K2} occurs in Aliases, the key of the entry is changed to K2. If the same K1 occurs more than once in Aliases, only the first occurrence is used.
  Types: `Aliases :: [{Key, Key}], Key :: term(), ListIn :: [term()], ListOut :: [term()]`.
  """.
  -spec substitute_aliases(Aliases, ListIn) -> ListOut.

  -doc """
  Substitutes keys of boolean-valued properties and simultaneously negates their values.
  Types: `Negations :: [{Key1, Key2}], Key1 :: term(), Key2 :: term(), ListIn :: [term()], ListOut :: [term()]`.
  """.
  -spec substitute_negations(Negations, ListIn) -> ListOut.

  -doc """
  Converts the property list List to a map.
  Types: `List :: [Shorthand | {Key, Value} | term()], Map :: #{Shorthand => true, Key => Value}, Shorthand :: atom(), Key :: term(), Value :: term()`.
  """.
  -spec to_map(List) -> Map.

  -doc """
  Converts the property list List to a map after applying the normalizations given in Stages.
  Types: `List :: [term()], Stages :: [Operation], Operation :: {aliases, Aliases} | {negations, Negations} | {expand, Expansions}, Aliases :: [{Key, Key}], Negations :: [{Key, Key}], Expansions :: [{Property :: property(), Expansion :: [term()]}], Map :: #{term() => term()}`.
  """.
  -spec to_map(List, Stages) -> Map.

  -doc """
  Unfolds all occurrences of atoms in ListIn to tuples {Atom, true}.
  Types: `ListIn :: [term()], ListOut :: [term()]`.
  """.
  -spec unfold(ListIn) -> ListOut.
