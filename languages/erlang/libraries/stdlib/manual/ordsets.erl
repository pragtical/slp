-doc """
Erlang/OTP stdlib module. Call its exports as `ordsets:Function(Args)`.
""".
-module(ordsets).

  -doc """
  Returns a new ordered set formed from Ordset1 with Element inserted.
  Types: `Element :: E, Ordset1 :: ordset(T), Ordset2 :: ordset(T | E)`.
  """.
  -spec add_element(Element, Ordset1) -> Ordset2.

  -doc """
  Returns a copy of Ordset1 with Element removed.
  Types: `Element :: term(), Ordset1 :: ordset(T), Ordset2 :: ordset(T)`.
  """.
  -spec del_element(Element, Ordset1) -> Ordset2.

  -doc """
  Filters elements in Ordset1 using predicate function Pred.
  Types: `Pred :: fun((Element :: T) -> boolean()), Ordset1 :: ordset(T), Ordset2 :: ordset(T)`.
  """.
  -spec filter(Pred, Ordset1) -> Ordset2.

  -doc """
  Calls Fun(Elem) for each Elem of Ordset1 to update or remove elements from Ordset1.
  Types: `Fun :: fun((Element1 :: T1) -> boolean() | {true, Element2 :: T2}), Ordset1 :: ordset(T1), Ordset2 :: ordset(T1 | T2)`.
  """.
  -spec filtermap(Fun, Ordset1) -> Ordset2.

  -doc """
  Folds Function over every element in Ordset and returns the final value of the accumulator.
  Types: `Function :: fun((Element :: T, AccIn :: term()) -> AccOut :: term()), Ordset :: ordset(T), Acc0 :: term(), Acc1 :: term()`.
  """.
  -spec fold(Function, Acc0, Ordset) -> Acc1.

  -doc """
  Returns an ordered set of the elements in List.
  Types: `List :: [T], Ordset :: ordset(T)`.
  """.
  -spec from_list(List) -> Ordset.

  -doc """
  Returns the intersection of the non-empty list of sets.
  Types: `OrdsetList :: [ordset(_), ...], Ordset :: ordset(_)`.
  """.
  -spec intersection(OrdsetList) -> Ordset.

  -doc """
  Returns the intersection of Ordset1 and Ordset2.
  Types: `Ordset1 :: ordset(_), Ordset2 :: ordset(_), Ordset3 :: ordset(_)`.
  """.
  -spec intersection(Ordset1, Ordset2) -> Ordset3.

  -doc """
  Returns true if Ordset1 and Ordset2 are disjoint; otherwise, returns false.
  Types: `Ordset1 :: ordset(_), Ordset2 :: ordset(_)`.
  """.
  -spec is_disjoint(Ordset1, Ordset2) -> boolean().

  -doc """
  Returns true if Element is an element of Ordset; otherwise, returns false.
  Types: `Element :: term(), Ordset :: ordset(_)`.
  """.
  -spec is_element(Element, Ordset) -> boolean().

  -doc """
  Returns true if Ordset is an empty set; otherwise, returns false.
  Types: `Ordset :: ordset(_)`.
  """.
  -spec is_empty(Ordset) -> boolean().

  -doc """
  Returns true if Ordset1 and Ordset2 are equal, that is, if every element of one set is also a member of the other set; otherwise, returns false.
  Types: `Ordset1 :: ordset(_), Ordset2 :: ordset(_)`.
  """.
  -spec is_equal(Ordset1, Ordset2) -> boolean().

  -doc """
  Returns true if Ordset is an ordered set of elements; otherwise, returns false.
  Types: `Ordset :: term()`.
  """.
  -spec is_set(Ordset) -> boolean().

  -doc """
  Returns true when every element of Ordset1 is also a member of Ordset2; otherwise, returns false.
  Types: `Ordset1 :: ordset(_), Ordset2 :: ordset(_)`.
  """.
  -spec is_subset(Ordset1, Ordset2) -> boolean().

  -doc """
  Maps elements in Ordset1 with mapping function Fun.
  Types: `Fun :: fun((Element1 :: T1) -> Element2 :: T2), Ordset1 :: ordset(T1), Ordset2 :: ordset(T2)`.
  """.
  -spec map(Fun, Ordset1) -> Ordset2.

  -doc """
  Returns a new empty ordered set.
  """.
  -spec new() -> ordset(none()).

  -doc """
  Returns the number of elements in Ordset.
  Types: `Ordset :: ordset(_)`.
  """.
  -spec size(Ordset) -> non_neg_integer().

  -doc """
  Returns a new ordered set containing the elements of Ordset1 that are not elements in Ordset2.
  Types: `Ordset1 :: ordset(_), Ordset2 :: ordset(_), Ordset3 :: ordset(_)`.
  """.
  -spec subtract(Ordset1, Ordset2) -> Ordset3.

  -doc """
  Returns the elements of Ordset as a list.
  Types: `Ordset :: ordset(T), List :: [T]`.
  """.
  -spec to_list(Ordset) -> List.

  -doc """
  Returns the union of a list of sets.
  Types: `OrdsetList :: [ordset(T)], Ordset :: ordset(T)`.
  """.
  -spec union(OrdsetList) -> Ordset.

  -doc """
  Returns the union of Ordset1 and Ordset2.
  Types: `Ordset1 :: ordset(T1), Ordset2 :: ordset(T2), Ordset3 :: ordset(T1 | T2)`.
  """.
  -spec union(Ordset1, Ordset2) -> Ordset3.
