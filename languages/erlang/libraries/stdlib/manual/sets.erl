-doc """
Erlang/OTP stdlib module. Call its exports as `sets:Function(Args)`.
""".
-module(sets).

  -doc """
  Returns a new set formed from Set1 with Element inserted.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec add_element(Element, Set1) -> Set2.

  -doc """
  Returns a copy of Set1 with Element removed.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec del_element(Element, Set1) -> Set2.

  -doc """
  Filters elements in Set1 using predicate function Pred.
  Types: `Pred :: fun((Element) -> boolean()), Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec filter(Pred, Set1) -> Set2.

  -doc """
  Calls Fun(Elem) for each Elem of Set1 to update or remove elements from Set1.
  Types: `Fun :: fun((Element1) -> boolean() | {true, Element2}), Set1 :: set(Element1), Set2 :: set(Element1 | Element2)`.
  """.
  -spec filtermap(Fun, Set1) -> Set2.

  -doc """
  Folds Function over every element in Set and returns the final value of the accumulator.
  Types: `Function :: fun((Element, AccIn) -> AccOut), Set :: set(Element), Acc0 :: Acc, Acc1 :: Acc, AccIn :: Acc, AccOut :: Acc`.
  """.
  -spec fold(Function, Acc0, Set) -> Acc1.

  -doc """
  Returns a set of the elements in List.
  Types: `List :: [Element], Set :: set(Element)`.
  """.
  -spec from_list(List) -> Set.

  -doc """
  Returns a set of the elements in List of the given version.
  Types: `List :: [Element], Set :: set(Element)`.
  """.
  -spec from_list(List, [{version, 1..2}]) -> Set.

  -doc """
  Returns the intersection of the non-empty list of sets.
  Types: `SetList :: [set(Element), ...], Set :: set(Element)`.
  """.
  -spec intersection(SetList) -> Set.

  -doc """
  Returns the intersection of Set1 and Set2.
  Types: `Set1 :: set(Element), Set2 :: set(Element), Set3 :: set(Element)`.
  """.
  -spec intersection(Set1, Set2) -> Set3.

  -doc """
  Returns true if Set1 and Set2 are disjoint; otherwise, returns false.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec is_disjoint(Set1, Set2) -> boolean().

  -doc """
  Returns true if Element is an element of Set; otherwise, returns false.
  Types: `Set :: set(Element)`.
  """.
  -spec is_element(Element, Set) -> boolean().

  -doc """
  Returns true if Set is an empty set; otherwise, returns false.
  Types: `Set :: set()`.
  """.
  -spec is_empty(Set) -> boolean().

  -doc """
  Returns true if Set1 and Set2 are equal, that is, if every element of one set is also a member of the other set; otherwise, returns false.
  Types: `Set1 :: set(), Set2 :: set()`.
  """.
  -spec is_equal(Set1, Set2) -> boolean().

  -doc """
  Returns true if Set appears to be a set of elements; otherwise, returns false.
  Types: `Set :: term()`.
  """.
  -spec is_set(Set) -> boolean().

  -doc """
  Returns true when every element of Set1 is also a member of Set2; otherwise, returns false.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec is_subset(Set1, Set2) -> boolean().

  -doc """
  Maps elements in Set1 with mapping function Fun.
  Types: `Fun :: fun((Element1) -> Element2), Set1 :: set(Element1), Set2 :: set(Element2)`.
  """.
  -spec map(Fun, Set1) -> Set2.

  -doc """
  Returns a new empty set.
  """.
  -spec new() -> set(none()).

  -doc """
  Returns a new empty set of the given version.
  """.
  -spec new([{version, 1..2}]) -> set(none()).

  -doc """
  Returns the number of elements in Set.
  Types: `Set :: set()`.
  """.
  -spec size(Set) -> non_neg_integer().

  -doc """
  Returns a new set containing the elements of Set1 that are not elements in Set2.
  Types: `Set1 :: set(Element), Set2 :: set(Element), Set3 :: set(Element)`.
  """.
  -spec subtract(Set1, Set2) -> Set3.

  -doc """
  Returns the elements of Set as a list.
  Types: `Set :: set(Element), List :: [Element]`.
  """.
  -spec to_list(Set) -> List.

  -doc """
  Returns the union of a list of sets.
  Types: `SetList :: [set(Element)], Set :: set(Element)`.
  """.
  -spec union(SetList) -> Set.

  -doc """
  Returns the union of Set1 and Set2.
  Types: `Set1 :: set(Element), Set2 :: set(Element), Set3 :: set(Element)`.
  """.
  -spec union(Set1, Set2) -> Set3.
