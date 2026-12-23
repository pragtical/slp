-doc """
Sequence operations on lists. Pass anonymous functions such as `fun(X) -> X * 2 end` to higher-order operations.
""".
-module(lists).
  -doc """
  Apply the supplied transformation to each element in order. Use a filter to exclude elements.
  """.
  -spec map(Fun, List1) -> list().

  -doc """
  Keep elements for which the predicate succeeds.
  """.
  -spec filter(Pred, List1) -> list().

  -doc """
  Visit items from left to right with `Fun(Item, Acc)`. An empty input returns the initial accumulator.
  """.
  -spec foldl(Fun, Acc0, List) -> term().
  -doc """
  Check membership without inserting a missing entry.
  """.
  -spec member(Elem, List) -> boolean().

  -doc """
  Reverse the order of the elements.
  """.
  -spec reverse(List) -> list().

  -doc """
  Order elements using the supplied comparison or the default ordering.
  """.
  -spec sort(List) -> list().

  -doc """
  Generate consecutive integers from the first bound through the last. For example, `lists:seq(2, 4)` produces `[2,3,4]`.
  """.
  -spec seq(From, To) -> [integer()].

  -doc """
  Add the numbers in a list. An empty list yields zero.
  """.
  -spec sum(List) -> number().
