-doc """
Erlang/OTP stdlib module. Call its exports as `gb_trees:Function(Args)`.
""".
-module(gb_trees).

  -doc """
  Rebalances Tree1.
  Types: `Tree1 :: tree(Key, Value), Tree2 :: tree(Key, Value)`.
  """.
  -spec balance(Tree1) -> Tree2.

  -doc """
  Removes the node with key Key from Tree1, returning the new tree; raises an exception if Key is not present.
  Types: `Tree1 :: tree(Key, Value), Tree2 :: tree(Key, Value)`.
  """.
  -spec delete(Key, Tree1) -> Tree2.

  -doc """
  Removes the node with key Key from Tree1 if present and returns the resulting tree; otherwise, returns Tree1 unchanged.
  Types: `Tree1 :: tree(Key, Value), Tree2 :: tree(Key, Value)`.
  """.
  -spec delete_any(Key, Tree1) -> Tree2.

  -doc """
  Returns a new empty tree.
  """.
  -spec empty() -> tree(none(), none()).

  -doc """
  Inserts Key with value Value into Tree1 if not present, or updates the value for Key to Value if present; returns the new tree.
  Types: `Tree1 :: tree(Key, Value), Tree2 :: tree(Key, Value)`.
  """.
  -spec enter(Key, Value, Tree1) -> Tree2.

  -doc """
  Returns a tree of the key-value tuples in List, where List can be unordered and contain duplicate keys.
  Types: `List :: [{Key, Value}], Tree :: tree(Key, Value)`.
  """.
  -spec from_list(List) -> Tree.

  -doc """
  Turns an ordered list List of key-value tuples into a tree.
  Types: `List :: [{Key, Value}], Tree :: tree(Key, Value)`.
  """.
  -spec from_orddict(List) -> Tree.

  -doc """
  Retrieves the value stored with Key in Tree; raises an exception if Key is not present.
  Types: `Tree :: tree(Key, Value)`.
  """.
  -spec get(Key, Tree) -> Value.

  -doc """
  Inserts Key with value Value into Tree1, returning the new tree; raises an exception if Key is already present.
  Types: `Tree1 :: tree(Key, Value), Tree2 :: tree(Key, Value)`.
  """.
  -spec insert(Key, Value, Tree1) -> Tree2.

  -doc """
  Returns true if Key is present in Tree; otherwise, returns false.
  Types: `Tree :: tree(Key, Value :: term())`.
  """.
  -spec is_defined(Key, Tree) -> boolean().

  -doc """
  Returns true if Tree is an empty tree; otherwise, returns false.
  Types: `Tree :: tree()`.
  """.
  -spec is_empty(Tree) -> boolean().

  -doc """
  Equivalent to iterator(Tree, ordered).
  Types: `Tree :: tree(Key, Value), Iter :: iter(Key, Value)`.
  """.
  -spec iterator(Tree) -> Iter.

  -doc """
  Returns an iterator that can be used for traversing the entries of Tree in either ordered or reversed direction; see next/1.
  Types: `Tree :: tree(Key, Value), Iter :: iter(Key, Value), Order :: ordered | reversed`.
  """.
  -spec iterator(Tree, Order) -> Iter.

  -doc """
  Equivalent to iterator_from(Key, Tree, ordered).
  Types: `Tree :: tree(Key, Value), Iter :: iter(Key, Value)`.
  """.
  -spec iterator_from(Key, Tree) -> Iter.

  -doc """
  Returns an iterator over the entries of Tree in the given Order, starting from Key or, if absent, the first key that follows in the iteration order, if any; see next/1.
  Types: `Tree :: tree(Key, Value), Iter :: iter(Key, Value), Order :: ordered | reversed`.
  """.
  -spec iterator_from(Key, Tree, Order) -> Iter.

  -doc """
  Returns the keys in Tree as an ordered list.
  Types: `Tree :: tree(Key, Value :: term())`.
  """.
  -spec keys(Tree) -> [Key].

  -doc """
  Returns {Key2, Value}, where Key2 is the least key strictly greater than Key1, and Value is the value associated with this key.
  Types: `Key1 :: Key, Key2 :: Key, Tree :: tree(Key, Value)`.
  """.
  -spec larger(Key1, Tree) -> none | {Key2, Value}.

  -doc """
  Returns {Key, Value}, where Key is the largest key in Tree, and Value is the value associated with this key.
  Types: `Tree :: tree(Key, Value)`.
  """.
  -spec largest(Tree) -> {Key, Value}.

  -doc """
  Looks up Key in Tree and returns {value, Value} if found, or none if not present.
  Types: `Tree :: tree(Key, Value)`.
  """.
  -spec lookup(Key, Tree) -> none | {value, Value}.

  -doc """
  Maps Function(K, V1) -> V2 to all key-value pairs of tree Tree1, returning a new tree Tree2 with the same set of keys as Tree1 and the new set of values V2.
  Types: `Function :: fun((K :: Key, V1 :: Value1) -> V2 :: Value2), Tree1 :: tree(Key, Value1), Tree2 :: tree(Key, Value2)`.
  """.
  -spec map(Function, Tree1) -> Tree2.

  -doc """
  Returns {Key, Value, Iter2}, where Key is the next key referred to by iterator Iter1, and Iter2 is the new iterator to be used for traversing the remaining nodes, or the atom none if no nodes remain.
  Types: `Iter1 :: iter(Key, Value), Iter2 :: iter(Key, Value)`.
  """.
  -spec next(Iter1) -> none | {Key, Value, Iter2}.

  -doc """
  Returns the number of nodes in Tree.
  Types: `Tree :: tree()`.
  """.
  -spec size(Tree) -> non_neg_integer().

  -doc """
  Returns {Key2, Value}, where Key2 is the greatest key strictly less than Key1, and Value is the value associated with this key.
  Types: `Key1 :: Key, Key2 :: Key, Tree :: tree(Key, Value)`.
  """.
  -spec smaller(Key1, Tree) -> none | {Key2, Value}.

  -doc """
  Returns {Key, Value}, where Key is the smallest key in Tree, and Value is the value associated with this key.
  Types: `Tree :: tree(Key, Value)`.
  """.
  -spec smallest(Tree) -> {Key, Value}.

  -doc """
  Returns a value Value from the node with key Key and a new tree Tree2 with that node removed.
  Types: `Tree1 :: tree(Key, _), Tree2 :: tree(Key, _), Key :: term(), Value :: term()`.
  """.
  -spec take(Key, Tree1) -> {Value, Tree2}.

  -doc """
  Returns a value Value from the node with key Key and a new tree Tree2 with that node removed; returns error if Key is not present in Tree1.
  Types: `Tree1 :: tree(Key, _), Tree2 :: tree(Key, _), Key :: term(), Value :: term()`.
  """.
  -spec take_any(Key, Tree1) -> {Value, Tree2} | error.

  -doc """
  Returns {Key, Value, Tree2}, where Key is the largest key in Tree1, Value is the value associated with this key, and Tree2 is this tree with the corresponding node deleted.
  Types: `Tree1 :: tree(Key, Value), Tree2 :: tree(Key, Value)`.
  """.
  -spec take_largest(Tree1) -> {Key, Value, Tree2}.

  -doc """
  Returns {Key, Value, Tree2}, where Key is the smallest key in Tree1, Value is the value associated with that key, and Tree2 is the tree with the corresponding node removed.
  Types: `Tree1 :: tree(Key, Value), Tree2 :: tree(Key, Value)`.
  """.
  -spec take_smallest(Tree1) -> {Key, Value, Tree2}.

  -doc """
  Converts a tree into an ordered list of key-value tuples.
  Types: `Tree :: tree(Key, Value)`.
  """.
  -spec to_list(Tree) -> [{Key, Value}].

  -doc """
  Updates Key to value Value in Tree1 and returns the new tree.
  Types: `Tree1 :: tree(Key, Value), Tree2 :: tree(Key, Value)`.
  """.
  -spec update(Key, Value, Tree1) -> Tree2.

  -doc """
  Returns the values in Tree as an ordered list, sorted by their corresponding keys.
  Types: `Tree :: tree(Key :: term(), Value)`.
  """.
  -spec values(Tree) -> [Value].
