-doc """
Erlang/OTP stdlib module. Call its exports as `gb_sets:Function(Args)`.
""".
-module(gb_sets).

  -doc """
  Equivalent to add_element(Element, Set1).
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec add(Element, Set1) -> Set2.

  -doc """
  Returns a new set formed from Set1 with Element inserted.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec add_element(Element, Set1) -> Set2.

  -doc """
  Rebalances the tree representation of Set1.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec balance(Set1) -> Set2.

  -doc """
  Equivalent to delete_any(Element, Set1).
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec del_element(Element, Set1) -> Set2.

  -doc """
  Returns a new set formed from Set1 with Element removed, assuming Element is present in Set1.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec delete(Element, Set1) -> Set2.

  -doc """
  Returns a new set formed from Set1 with Element removed.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec delete_any(Element, Set1) -> Set2.

  -doc """
  Equivalent to subtract(Set1, Set2).
  Types: `Set1 :: set(Element), Set2 :: set(Element), Set3 :: set(Element)`.
  """.
  -spec difference(Set1, Set2) -> Set3.

  -doc """
  Returns a new empty set.
  Types: `Set :: set(none())`.
  """.
  -spec empty() -> Set.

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
  Types: `Function :: fun((Element, AccIn) -> AccOut), Acc0 :: Acc, Acc1 :: Acc, AccIn :: Acc, AccOut :: Acc, Set :: set(Element)`.
  """.
  -spec fold(Function, Acc0, Set) -> Acc1.

  -doc """
  Returns a set of the elements in List, where List can be unordered and contain duplicates.
  Types: `List :: [Element], Set :: set(Element)`.
  """.
  -spec from_list(List) -> Set.

  -doc """
  Turns an ordered list without duplicates List into a set.
  Types: `List :: [Element], Set :: set(Element)`.
  """.
  -spec from_ordset(List) -> Set.

  -doc """
  Returns a new set formed from Set1 with Element inserted, assuming Element is not already present.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec insert(Element, Set1) -> Set2.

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
  Equivalent to is_member(Element, Set).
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
  Returns true if Element is an element of Set; otherwise, returns false.
  Types: `Set :: set(Element)`.
  """.
  -spec is_member(Element, Set) -> boolean().

  -doc """
  Returns true if Term appears to be a set; otherwise, returns false.
  Types: `Term :: term()`.
  """.
  -spec is_set(Term) -> boolean().

  -doc """
  Returns true when every element of Set1 is also a member of Set2; otherwise, returns false.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec is_subset(Set1, Set2) -> boolean().

  -doc """
  Equivalent to iterator(Set, ordered).
  Types: `Set :: set(Element), Iter :: iter(Element)`.
  """.
  -spec iterator(Set) -> Iter.

  -doc """
  Returns an iterator that can be used for traversing the entries of Set in either ordered or reversed direction; see next/1.
  Types: `Set :: set(Element), Iter :: iter(Element), Order :: ordered | reversed`.
  """.
  -spec iterator(Set, Order) -> Iter.

  -doc """
  Equivalent to iterator_from(Element, Set, ordered).
  Types: `Set :: set(Element), Iter :: iter(Element)`.
  """.
  -spec iterator_from(Element, Set) -> Iter.

  -doc """
  Returns an iterator over members of Set in the given Order, starting from Element or, if absent, the first member that follows in the iteration order, if any; see next/1.
  Types: `Set :: set(Element), Iter :: iter(Element), Order :: ordered | reversed`.
  """.
  -spec iterator_from(Element, Set, Order) -> Iter.

  -doc """
  Returns {found, Element2}, where Element2 is the least element strictly greater than Element1.
  Types: `Element1 :: Element, Element2 :: Element, Set :: set(Element)`.
  """.
  -spec larger(Element1, Set) -> none | {found, Element2}.

  -doc """
  Returns the largest element in Set.
  Types: `Set :: set(Element)`.
  """.
  -spec largest(Set) -> Element.

  -doc """
  Maps elements in Set1 with mapping function Fun.
  Types: `Fun :: fun((Element1) -> Element2), Set1 :: set(Element1), Set2 :: set(Element2)`.
  """.
  -spec map(Fun, Set1) -> Set2.

  -doc """
  Returns a new empty set.
  Types: `Set :: set(none())`.
  """.
  -spec new() -> Set.

  -doc """
  Returns {Element, Iter2}, where Element is the first element referred to by iterator Iter1, and Iter2 is the new iterator to be used for traversing the remaining elements, or the atom none if no elements remain.
  Types: `Iter1 :: iter(Element), Iter2 :: iter(Element)`.
  """.
  -spec next(Iter1) -> {Element, Iter2} | none.

  -doc """
  Returns a set containing only element Element.
  """.
  -spec singleton(Element) -> set(Element).

  -doc """
  Returns the number of elements in Set.
  Types: `Set :: set()`.
  """.
  -spec size(Set) -> non_neg_integer().

  -doc """
  Returns {found, Element2}, where Element2 is the greatest element strictly less than Element1.
  Types: `Element1 :: Element, Element2 :: Element, Set :: set(Element)`.
  """.
  -spec smaller(Element1, Set) -> none | {found, Element2}.

  -doc """
  Returns the smallest element in Set.
  Types: `Set :: set(Element)`.
  """.
  -spec smallest(Set) -> Element.

  -doc """
  Returns a new set containing the elements of Set1 that are not elements in Set2.
  Types: `Set1 :: set(Element), Set2 :: set(Element), Set3 :: set(Element)`.
  """.
  -spec subtract(Set1, Set2) -> Set3.

  -doc """
  Returns {Element, Set2}, where Element is the largest element in Set1, and Set2 is this set with Element deleted.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec take_largest(Set1) -> {Element, Set2}.

  -doc """
  Returns {Element, Set2}, where Element is the smallest element in Set1, and Set2 is this set with Element deleted.
  Types: `Set1 :: set(Element), Set2 :: set(Element)`.
  """.
  -spec take_smallest(Set1) -> {Element, Set2}.

  -doc """
  Returns the elements of Set as an ordered list.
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
